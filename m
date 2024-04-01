From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `nixosOptionsDoc.optionsMarkdown`: init, with anchors
Date: Mon, 01 Apr 2024 19:49:26 +0000
Message-ID: <300309.rc1546779445@nixpkgs.nixlore.dev>
In-Reply-To: <300309.patch.640f2068a7b9@nixpkgs.nixlore.dev>
References: <300309@nixpkgs.nixlore.dev> <300309.patch.640f2068a7b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300309#discussion_r1546779445
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -106,6 +108,21 @@ in rec {
> [...]
> +  # anchors are enabled by default, but any new extensions should probably be disabled by default.
> +  optionsMarkdown = pkgs.runCommand "options.md" {
> +    nativeBuildInputs = [ pkgs.nixos-render-docs ];
> +  } ''
> +    nixos-render-docs -j $NIX_BUILD_CORES options commonmark \
> +      --manpage-urls ${pkgs.path + "/doc/manpage-urls.json"} \
> +      --revision ${lib.escapeShellArg revision}${
> +        lib.optionalString markdownAnchors '' \

this is somewhat confusing. we're not optimizing for minimal whitespace here
```suggestion
      --revision ${lib.escapeShellArg revision} \
      ${lib.optionalString markdownAnchors ''
```
