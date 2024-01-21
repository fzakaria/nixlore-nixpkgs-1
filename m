From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless Podman container cannot resolve DNS after enabling systemd-resolved
Date: Sun, 21 Jan 2024 16:00:26 +0000
Message-ID: <282361.c1902679398@nixpkgs.nixlore.dev>
In-Reply-To: <282361@nixpkgs.nixlore.dev>
References: <282361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282361#issuecomment-1902679398
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefossguy okay, I stand corrected, this is an actual issue within podman then, with this configuration it *should* work as far as I can tell.
As you're on the regular release channel you should be getting virtually identical packages to me (on a flake-based setup), though verification would be nice, could you send the output of `readlink /nix/var/nix/profiles/per-user/root/channels/nixos` as well as the path of podman (e.g. mine is: `/nix/store/mbmy1201f8lnsai9fj0mw0jijfi0zs44-podman-4.7.2`) just so we're *sure* we're using the same version.

*If* we are on the same version then adding aardvark-dns to your path won't be necessary since it's already pulled in via podman indirectly (`nix run nixpkgs#nix-tree -- /run/current-system` should show `[…] ⇒ podman-4.7.2 ⇒ podman-helper-binary-wrapper ⇒ { netavark-1.7.0, aardvark-dns-1.8.0 }` to be somewhere in there.

You can check whether aardvark-dns is being used by looking in your host-side process list when a container is running, when using `--network` to run a container there should be an `aardvark-dns` process.

I tried stracing this on my end, here are some snippets:

```text
# getting the initial request (this was `apt update` running in a debian container)
[pid 16373] 15:29:28.456799 [  45] recvfrom(9, "\270Y\1\0\0\1\0\0\0\0\0\0\3deb\6debian\3org\0\0\34\0\1", 4096, 0, {sa_family=AF_INET, sin_port=htons(58803), sin_addr=inet_addr("10.89.0.3")}, [128 => 16]) = 32
# creating an outbound socket
[pid 16382] 15:29:28.457109 [  41] socket(AF_INET, SOCK_DGRAM|SOCK_CLOEXEC|SOCK_NONBLOCK, IPPROTO_IP) = 10
# and binding to all IPv4s
[pid 16382] 15:29:28.457199 [  49] bind(10, {sa_family=AF_INET, sin_port=htons(53033), sin_addr=inet_addr("0.0.0.0")}, 16) = 0
# sending the request onwards
sendto(10, "\224\204\1\0\0\1\0\0\0\0\0\0\3deb\6debian\3org\0\0\1\0\1", 32, MSG_NOSIGNAL, {sa_family=AF_INET, sin_port=htons(53), sin_addr=inet_addr("10.0.2.3")}, 16) = 32
```

The 10.0.2.3 is not actually in use on my machine (the machine's got two interfaces, one purely IPv6 sitting in a /64, one a single routed /32 IPv4).
[10.0.2.3 is what slirp usually uses](https://www.mankier.com/1/slirp4netns), which you might also know from running qemu with user networking.
When stracing the *slirp4netns* process, I also see the request showing up as a `read()`, followed by this:

```text
openat(AT_FDCWD, "/etc/resolv.conf", O_RDONLY) = -1 ENOENT (No such file or directory)
```

On a hunch I decided to remove the */etc/resolv.conf* symlink and replace it with a file with the exact same content (note: do **not** use in production, this is just for testing: `(cat /etc/resolv.conf && sudo rm /etc/resolv.conf) | sudo sponge /etc/resolv.conf`).

The `openat()` now succeeds and is followed by this:

```text
sendto(3, "\377r\1\0\0\1\0\0\0\0\0\0\3deb\6debian\3org\0\0\34\0\1", 32, 0, {sa_family=AF_INET, sin_port=htons(53), sin_addr=inet_addr("127.0.0.53")}, 16)
34625
```

It seems that the culprit here is that the symlink is copied rather than the underlying file which causes the slirp side of things to break.
*However* this continues one step further.
With resolved on NixOS the */etc/resolv.conf* symlink doesn't just point at */run/systemd/resolve/stub-resolv.conf*, No, instead it points at */etc/static/resolv.conf* and from there points to the one in */run*.
Since `/etc/static` however is also a symlink to the nix store, this is where things *probably* break.
You see, if */etc/resolv.conf* is a file it works, if */etc/resolv.conf* is a symlink directly to */run* it also works, yet as soon as */etc/static* and thereby */nix* is involved it does not work anymore.
Now if you look at [the slirp documentation I linked above](https://www.mankier.com/1/slirp4netns) you'll find that there's an interesting `--enable-sandbox`, one which the *slirp4netns* process is actually using on my machine:

> (since v0.4.0) enter the user namespace and create a new mount namespace where only `/etc` and `/run` are mounted from the host.

This sandbox [seems to be 100% hardcoded to those directories](https://github.com/rootless-containers/slirp4netns/blob/14d75cb8d5b41e05fa3b4df9bd6855301bc06cbe/sandbox.c#L107).

I do not see a lot of solutions here to be honest.
The obvious one is disabling the sandbox (which should be possible for a user in the podman configs, I haven't checked), however that's disabling a meaningful sandbox.
The other one would be to literally patch `/nix/store` into those mounts on the NixOS side of things.
We could also report this to *slirp4netns* upstream and see if there's anything there to be done about this, ideally adding a flag for additional directories in the sandbox.
And then there'd be the last one, which is definitely actionable on the NixOS side of things, but I'm not sure if it's feasible, and that's to make the symlink at */etc/resolv.conf* point **directly** at */run* instead of via the static symlink part, however that mechanism exists for a reason.
