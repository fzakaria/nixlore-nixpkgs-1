From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: radicle: empty keys & config file
Date: Wed, 28 Aug 2024 18:46:12 +0000
Message-ID: <337988.c2316031958@nixpkgs.nixlore.dev>
In-Reply-To: <337988@nixpkgs.nixlore.dev>
References: <337988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337988#issuecomment-2316031958
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Jappie3, those files are expected to appear empty from the host because they are mounted (using `BindReadOnlyPaths=`) in a private mount namespace (using [`PrivateMounts=true`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#PrivateMounts=)):
> If set, the processes of this unit will be run in their own private file system (mount) namespace with all mount propagation from the processes towards the host's main file system namespace turned off. This means any file system mount points established or removed by the unit's processes will be private to them and not be visible to the host. 

You can still access them using `nsenter`:
```console
$ cat /var/lib/radicle/keys/radicle.pub 

$ nsenter --mount --target "$(systemctl show --property MainPID --value radicle-node.service)" /nix/store/ysqx2xfzygv2rxl7nxnw48276z5ckppn-coreutils-9.5/bin/cat /var/lib/radicle/keys/radicle.pub 
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDHIAk9u8mj2oMHc+CdQsThPYeqD018GDU8B1Gy7SRPw radicle
```

Note that because `/nix/store` is not mounted as a whole into that private mount namespace but only the needed closure (using [systemd-confinement](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/systemd-confinement.nix)), here `/nix/store/ysqx2xfzygv2rxl7nxnw48276z5ckppn-coreutils-9.5` has to be the same as the path listed in:
```console
$ systemctl cat radicle-node | grep 'BindReadOnlyPaths=.*coreutils'
```

Note also that the `rad-system` wrapper around `rad` is installed by the service whenever you need to call `rad` inside those private namespaces.

I'm closing the issue, feel free to reopen if you think it deserves reopening.
