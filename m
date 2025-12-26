From: "samos667" <samos667@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail --appimage tries to execute /bin/bash
Date: Fri, 26 Dec 2025 23:42:37 +0000
Message-ID: <293090.c3693482826@nixpkgs.nixlore.dev>
In-Reply-To: <293090@nixpkgs.nixlore.dev>
References: <293090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293090#issuecomment-3693482826
X-GitHub-Login: samos667
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your issue is mostly due to the fact you try to run a appimage (not designed to support a non FHS env) on Nixos.
If you try to exec the appimage directly outside the firejail you should have the exact same error(s)

envfs is useful for running shell script with hardcoded shebang, in that case the AppRun is a shell wrapper with '/bin/bash/' as shebang, but after the wrapper run a dynamically linked executable.

For most of appimage you will need a FHS environment with glibc, what [appimage-run](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/programs/appimage.nix) do.

So simply use appimage-run should do the trick right ? spoiler: not yet

appimage-run use [bwrap](https://github.com/NixOS/nixpkgs/blob/a117758841ceb93470228fd7b3a46110718a4f89/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L174) and bind/symlink (and more!) all the necessary dependency inside a isolated namespace.

So to be able to use appimage-run (and so bwrap) inside firejail you should use this profile config:

```
# ${pkgs.bwrap}/bin/bwrap
noblacklist /nix/store/your-nix-hash-bubblewrap-0.11.0/bin/bwrap

ignore seccomp !chroot
seccomp !chroot,!mount,!pivot_root,!umount2
```
based on https://github.com/netblue30/firejail/issues/6906#issuecomment-3316349578
