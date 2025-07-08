From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025.20250603 -> 2025.20250703
Date: Tue, 08 Jul 2025 11:30:53 +0000
Message-ID: <422381.rc2192241602@nixpkgs.nixlore.dev>
In-Reply-To: <422381.patch.d8c58b7af0a6@nixpkgs.nixlore.dev>
References: <422381@nixpkgs.nixlore.dev> <422381.patch.d8c58b7af0a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422381#discussion_r2192241602
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -533,35 +534,42 @@ rec {
> [...]
> +    in
> +    stdenv.mkDerivation rec {
> +      pname = "luametatex";
> +      version = "2.11.07";
> +
> +      src = fetchzip {
> +        name = "luametatex.src.zip";
> +        url = "https://github.com/gucci-on-fleek/context-packaging/releases/download/2025-06-12-14-21-B/luametatex.src.zip";

I assume you wanted to use ${context_packaging_release} here.

Even though I don't have TeX packaging experience, I'll probably merge the PR after this is fixed, since the changes look fine and the amsart+cleveref regression is pretty annoying.
