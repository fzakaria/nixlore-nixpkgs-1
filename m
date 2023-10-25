From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SFML segfaults
Date: Wed, 25 Oct 2023 19:06:27 +0000
Message-ID: <262727.c1779884263@nixpkgs.nixlore.dev>
In-Reply-To: <262727@nixpkgs.nixlore.dev>
References: <262727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262727#issuecomment-1779884263
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It works fine for me on NixOS unstable.

Yeah, I tested NixOS-23.05 in a VM, the same version works fine there.

> Have you tried adding `--pure` flag to nix-shell?

Refuses to work without $XAUTHORITY set. With it set, segfaults again.

Example
```console
$ nix-shell -p extremetuxracer --pure

[nix-shell:~]$ etr
Authorization required, but no authorization protocol specified
Failed to open X11 display; make sure the DISPLAY environment variable is set correctly
Aborted (core dumped)

[nix-shell:~]$ echo $DISPLAY
:0

[nix-shell:~]$ XAUTHORITY=/tmp/xauth_rBccpX etr
Segmentation fault (core dumped)

[nix-shell:~]$ XAUTHORITY=/tmp/xauth-1000-_0 etr
Segmentation fault (core dumped)

[nix-shell:~]$ XAUTHORITY=/tmp/this-path-does-not-exist etr
Authorization required, but no authorization protocol specified
Failed to open X11 display; make sure the DISPLAY environment variable is set correctly
Aborted (core dumped)
```
> Also since you're on Arch , did you run it with [NixGL](https://nixos.wiki/wiki/Nixpkgs_with_OpenGL_on_non-NixOS)?

Works for me! Thank you a lot.
