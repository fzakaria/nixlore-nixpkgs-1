From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmuxPlugins.extrakto: unstable-2021-04-04 -> 0-unstable-2024-08-25
Date: Thu, 10 Oct 2024 10:40:27 +0000
Message-ID: <338786.rc1795177924@nixpkgs.nixlore.dev>
In-Reply-To: <338786.patch.921e8400dc7d@nixpkgs.nixlore.dev>
References: <338786@nixpkgs.nixlore.dev> <338786.patch.921e8400dc7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338786#discussion_r1795177924
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -216,22 +216,23 @@ in rec {
> [...]
> -      wrapProgram $target/scripts/$f \
> -        --prefix PATH : ${with pkgs; lib.makeBinPath (
> -        [ pkgs.fzf pkgs.python3 pkgs.xclip ]
> -        )}
> -    done
> +      for f in extrakto.py extrakto_plugin.py; do
> +        sed -i -e 's|#!/usr/bin/env python3|#!${pkgs.python3}/bin/python3|g' $target/$f
> +      done

Using `patchShebangs` is easier and less prone to breakage than the `sed` invocation.
```suggestion
     patchShebangs extrakto.py extrakto_plugin.py
```
