From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Tue, 23 Jul 2024 19:38:08 +0000
Message-ID: <328422.rc1688618427@nixpkgs.nixlore.dev>
In-Reply-To: <328422.patch.d95b9673ca7e@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev> <328422.patch.d95b9673ca7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#discussion_r1688618427
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeve/package.nix b/pkgs/by-name/xe/xeve/package.nix
> @@ -18,55 +18,65 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ./0002-sse2neon-Cast-to-variable-type.patch
> -  ];
> -
> +  patches =
> +    lib.optionals (!lib.versionOlder "0.5.0" finalAttrs.version) (
> +      builtins.map fetchpatch2 [
> +        {
> +          url = "https://github.com/mpeg5/xeve/commit/07a6f2a6d13dfaa0f73c3752f8cd802c251d8252.patch?full_index";

It needs `?full_index=1`, FWIW (not that it should matter here).
