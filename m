From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Mon, 15 Dec 2025 16:38:17 +0000
Message-ID: <408414.rc2620105456@nixpkgs.nixlore.dev>
In-Reply-To: <408414.patch.9bfc2e203bf0@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.patch.9bfc2e203bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2620105456
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix b/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix
> @@ -0,0 +1,116 @@
> [...]
> +      fi
> +      runHook postConfigure
> +    '';
> +
> +    # Optionally regenerate the parser source from the defined grammar. In most
> +    # cases this should not be required as convention is to have this checked
> +    # in to the source repo.
> +    preBuild = lib.optionalString generate ''

the idealist in my thinks that maybe we should always generate. But it's probably going to break some grammars ? it's probably safer to keep optional for now. Let's focus on merging this first :)
