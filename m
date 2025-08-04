From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Mon, 04 Aug 2025 22:57:25 +0000
Message-ID: <409797.rc2252747509@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2236583350@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2236583350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2252747509
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -623,6 +628,58 @@ let
> [...]
> +
> +          cpeParts = defaultCPEParts // attrs.meta.identifiers.cpeParts or { };
> +          cpe = if hasAllParts cpeParts then makeCPE cpeParts else null;
> +
> +          possibleCPEPartsFuns = [
> +            tryCPEFullVersionWithVendor
> +            tryCPEPatchVersionInUpdateWithVendor
> +          ];

With the optimisation PR merged separately, I can actually see a very small profit from moving them to the outer scope, even if it's rather small (900KiB and 20k thunks).
