From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turnon: 2.6.3 -> 2.7.4
Date: Wed, 03 Sep 2025 16:22:47 +0000
Message-ID: <412512.rc2319488321@nixpkgs.nixlore.dev>
In-Reply-To: <412512.patch.b2883552a7dc@nixpkgs.nixlore.dev>
References: <412512@nixpkgs.nixlore.dev> <412512.patch.b2883552a7dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412512#discussion_r2319488321
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turnon/package.nix b/pkgs/by-name/tu/turnon/package.nix
> @@ -48,20 +55,23 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      mkdir -p "$out/share/glib-2.0/schemas"
> -      cp "schemas/gschemas.compiled" "$out/share/glib-2.0/schemas"
> -    '';
> +  postPatch = ''
> +    substituteInPlace justfile \
> +        --replace-fail "version := \`git describe\`" "version := \"${version}\"" \
> +        --replace-fail "DESTPREFIX := '/app'" "DESTPREFIX := '$out'" \
> +        --replace-fail "just --list" "just compile"

please document what this final replacement does and why it is needed
