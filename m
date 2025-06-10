From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanovna-saver: 0.6.8 -> 0.7.3
Date: Tue, 10 Jun 2025 19:33:43 +0000
Message-ID: <415518.rc2138636681@nixpkgs.nixlore.dev>
In-Reply-To: <415518.patch.14f3e32d02f4@nixpkgs.nixlore.dev>
References: <415518@nixpkgs.nixlore.dev> <415518.patch.14f3e32d02f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415518#discussion_r2138636681
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nanovna-saver/default.nix b/pkgs/applications/science/electronics/nanovna-saver/default.nix
> @@ -4,16 +4,28 @@
> [...]
> +  writeShellScriptBin,
>  }:
> +let
> +  # Matches the pyside6-uic and pyside6-rcc implementations
> +  # https://code.qt.io/cgit/pyside/pyside-setup.git/tree/sources/pyside-tools/pyside_tool.py?id=9b310d4c0654a244147766e382834b5e8bdeb762#n90
> +  pyside-tools-uic = writeShellScriptBin "pyside6-uic" ''
> +    exec ${qt6.qtbase}/libexec/uic -g python "$@"
> +  '';

This helper script is duplicated in [openusd](https://github.com/NixOS/nixpkgs/blob/0ab0fd44102fd7259708584c6eafb78b1aeee0d3/pkgs/development/python-modules/openusd/default.nix#L44-L50).
I think this minor duplication is okay and does not justify merging.
However, I am wondering why projects apparently expect pyside to provide this script, while our pyside doesn't include it. Is it because we are not building/including `pyside6-uic` on purpose for some reason?
