From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanovna-saver: 0.6.8 -> 0.7.3
Date: Tue, 10 Jun 2025 19:46:19 +0000
Message-ID: <415518.rc2138653828@nixpkgs.nixlore.dev>
In-Reply-To: <415518.rc2138636681@nixpkgs.nixlore.dev>
References: <415518@nixpkgs.nixlore.dev> <415518.rc2138636681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415518#discussion_r2138653828
X-GitHub-Login: bdd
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

[`pyside2-tools`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyside2-tools/default.nix) packs `uic` and `rcc` for Pyside 2. Though, I'm not quite certain if there are any packages that truly require these at build in the repo now.

I guess we can create a Pyside 6 version of this to reduce duplication between two packages.
