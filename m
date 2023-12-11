From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: appimage-run fails to run any appimage
Date: Mon, 11 Dec 2023 23:24:53 +0000
Message-ID: <269721.c1851055325@nixpkgs.nixlore.dev>
In-Reply-To: <269721@nixpkgs.nixlore.dev>
References: <269721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269721#issuecomment-1851055325
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first error seems to be this one:

```text
mkdir: cannot create directory ‘/nix/persistent/home/user/.local/cache/appimage-run’: Read-only file system
```

The remainder are just results of that directory not existing further down the line.

What's confusing to me is that this points to *~/.local/cache* instead of *~/.cache*, which would be caused by a changed `XDG_CACHE_HOME`.
This does indeed look like a misconfiguration of sorts.
If the following command works as intended, it is likely that `XDG_CACHE_HOME` points at a wrong directory, however this pretty much rules out an issue with *appimage-run*.

```bash
env "XDG_CACHE_HOME=$(mktemp -dp /tmp)" appimage-run -d balenaEtcher-1.18.11-x64.AppImage
```

(note that running this will create a directory in */tmp*, which *should* be possible even if your home directory is inaccessible in some locations, however it also means repeatedly running this command will create additional directories which you may want to clean up, if you're running on tmpfs it also requires some amount of memory to unpack the AppImage, you can point the `XDG_CACHE_HOME` to any directory that is *actually* writeable for your user)

For any further assistance the [Discourse](https://discourse.nixos.org) would be more appropriate.
(checking for what's mounted in your home directory using `findmnt --target ~/.local/cache` will probably point you in the right direction)
