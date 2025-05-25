From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Sun, 25 May 2025 08:07:09 +0000
Message-ID: <408414.rc2106121320@nixpkgs.nixlore.dev>
In-Reply-To: <408414.rc2104989548@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.rc2104989548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2106121320
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix b/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix
> @@ -0,0 +1,122 @@
> [...]
> +        cd ${location}
> +      ''
> +      + lib.optionalString generate ''
> +        tree-sitter generate
> +      '';
> +
> +    # When both scanner.{c,cc} exist, we should not link both since they may be the same but in
> +    # different languages. Just randomly prefer C++ if that happens.

Completely agree, however that will be a breaking change for the current grammar set.

Currently the following use a C++ scanner:
- HCL (`MichaHoffmann/tree-sitter-hcl/v1.1.0`), v1.1.1 was released last week and corrects this. Grammar has also moved to the `tree-sitter-grammars` org.
- Neorg (`nvim-neorg/tree-sitter-norg/v0.2.6`), still exists in current release.
- Vue (`ikatyang/tree-sitter-vue/91fe2754796cd8fba5f229505a23fa08f3546c06`), still exists in current release.
- YAML (`ikatyang/tree-sitter-yaml/0e36bed171768908f331ff7dff9d956bae016efb`), still exists in current release.

I've intentionally not redefined any grammar sources/versions here, or the way grammars are built. These quoted lines pop up as a change due to the file rename. Very happy to keep contributing some of those changes, but IMO they would benefit from seperate discussion so that this PR stays focused on the way grammar sources are declared only.
