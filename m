From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild --target-host fails over ssh with --use-remote-sudo and `RequestTTY=force` in NIX_SSHOPTS
Date: Sun, 21 Jan 2024 15:26:03 +0000
Message-ID: <282856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282856
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been seeing this over and over trying to rebuild multiple remote hosts – the general symptom is that it starts to copy the closure and then fails in the middle (in my experience, large store paths fail almost immediately, while smaller after a bunch of them have been copied).

A typical error looks something like this:

```
$ NIX_SSHOPTS="-o RequestTTY=force" nixos-rebuild switch --flake .#home --target-host home.local --use-remote-sudo
building the system configuration...
copying 56 paths...
copying path '/nix/store/12c9pivy26vxd2vh5mrgh8d532j2c3hn-udev-rules' to 'ssh://home.local'...
copying path '/nix/store/80f71myns8hgkc3cj6z2xb5d1cc54gwk-unit-prepare-kexec.service' to 'ssh://home.local'...
copying path '/nix/store/nrzy1s4nvvxxvm6v6g31jc1m5c2x7vf3-unit-pre-sleep.service' to 'ssh://home.local'...
copying path '/nix/store/px4jvh22y4jn9szk3nbkd1b1j1mmfnsy-useradd' to 'ssh://home.local'...
copying path '/nix/store/7c32rv4x5j7bp6y85yk7l2y9p7lk4aln-unit-post-resume.service' to 'ssh://home.local'...
copying path '/nix/store/6zmq0jvfdkw3hvqaakxfiv7jrxvbdyv9-unit-systemd-networkd.service' to 'ssh://home.local'...
copying path '/nix/store/73j43pwaighp5dxxj2snrp671rfc1zmn-unit-nix-gc.service' to 'ssh://home.local'...
copying path '/nix/store/am4j55fyx5cmzyjwf2v13hv0k5bzag9d-X-Restart-Triggers-sshd' to 'ssh://home.local'...
copying path '/nix/store/pg42jxac5llndzrgscpw1h119s7l025a-system-shutdown' to 'ssh://home.local'...
copying path '/nix/store/4w2k3y34h8c8bslnskz5crc2kx5svdq9-X-Restart-Triggers-reload-systemd-vconsole-setup' to 'ssh://home.local'...
copying path '/nix/store/q7aa6h7if0az71fzyzasyw8iws57rbv4-initrd-linux-6.1.73' to 'ssh://home.local'...
~^Z escape not available to multiplexed sessions
~B
~^Z escape not available to multiplexed sessions
~^Z escape not available to multiplexed sessions
~& escape not available to multiplexed sessions
~#
The following connections are open:
  NixOS/nix#1 mux-control (t16 [mux-control] r2 i0/0 o0/0 e[closed]/0 fd 5/5/-1 sock 5 cc -1 io 0x01/0x00)
  NixOS/nix#2 client-session (t4 [session] r0 i0/539024 o0/0 e[write]/4 fd 6/7/8 sock -1 cc 1 io 0x01/0x01)
~B
~^Z escape not available to multiplexed sessions
~?
Supported escape sequences:
 ~.   - terminate session
 ~B   - send a BREAK to the remote system
 ~R   - request rekey
 ~#   - list forwarded connections
 ~?   - this message
 ~~   - send the escape character by typing it twice
(Note that escapes are only recognized immediately after newline.)
~?
Supported escape sequences:
 ~.   - terminate session
 ~B   - send a BREAK to the remote system
 ~R   - request rekey
 ~#   - list forwarded connections
 ~?   - this message
 ~~   - send the escape character by typing it twice
(Note that escapes are only recognized immediately after newline.)
~& escape not available to multiplexed sessions
Shared connection to home.local closed.
error: writing to file: Broken pipe
```

A different variation of, I suspect, the same problem, is when it ends up in things like:

```
error (ignored): std::bad_alloc
error (ignored): std::bad_alloc
error: serialised integer 7577342048918991461 is too large for type 'j'
```

I’m not sure whether I am doing this correctly, but this is the only way of rebuilding a remote host with entering the sudo password that I found somewhere on the wiki. I suspect what’s happening here is that, with the TTY attached, `ssh` is trying to interpret the `~` escape in the binary data that is being copied?

The workaround that I am using is to run the command without `NIX_SSHOPTS` once to let it copy the closure first, and then run in the second time _with_ `NIX_SSHOPTS` to activate the system.

I think, it would be good to have an “official” reliable way of entering the password for `--use-remote-sudo` and not breaking stuff.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282856
