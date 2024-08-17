From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-tree-sitter: init at 1.1.2
Date: Sat, 17 Aug 2024 03:42:12 +0000
Message-ID: <333951.rc1720594712@nixpkgs.nixlore.dev>
In-Reply-To: <333951.rc1720071320@nixpkgs.nixlore.dev>
References: <333951@nixpkgs.nixlore.dev> <333951.rc1720071320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333951#discussion_r1720594712
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kak-tree-sitter/package.nix b/pkgs/by-name/ka/kak-tree-sitter/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    hash = "sha256-wBWfSyR8LGtug/mCD0bJ4lbdN3trIA/03AnCxZoEOSA=";
> +  };
> +
> +  cargoHash = "sha256-OQPUWqJAts8DbFNSsC/CmMCbuZ9TVxRTR05O7oiodKI=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # Tree-Sitter grammars are C programs that need to be compiled

> How does it work?

Tree sitter grammars are written using a javascript library that generates efficient C code. 
That C code is normally committed in the same repository as the original javascript code.
This weird process makes it easy for developers to write new grammars, and easy for code editors to install new grammars, all you need is a C compiler:
https://github.com/helix-editor/helix/blob/ff33b07756548935577aefc15cf48a1beb27b162/languages.toml#L512-L514

> Are C source files compiled when the editor starts, or something like that?

Something like that, but only once of course, for kak-tree-sitter you can install all declared grammars using `ktsctl sync --all`. If you add another grammar to your config, you can run it again.

> Why can't these files be precompiled?

They certainly can! Many are already packaged in `nixpkgs` [here](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/tools/parsing/tree-sitter/grammars).

I'm already using them, but it's janky for now: https://git.lelgenio.com/lelgenio/nixos-config/src/commit/9da25c99fe2f4e2255c52f6cdb65b2b54f98e119/user/kakoune/kak-tree-sitter.nix

The problem is that you'll frequently find yourself needing to install some grammar that is not packaged in `nixpkgs` or just don't want nix consume your life :laughing:

Adding `cc` to the `PATH` of `ktsctl` was not mandatory for this package to be useful, but since the consensus on `nixpkgs` is to add optional dependencies by default, I went with that.
