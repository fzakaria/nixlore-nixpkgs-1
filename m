From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Thu, 19 Jun 2025 15:17:42 +0000
Message-ID: <409797.rc2157258712@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2157223441@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2157223441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2157258712
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -623,6 +628,50 @@ let
> [...]
> +            edition = "";
> +            sw_edition = "";
> +            target_sw = "";
> +            target_hw = "";
> +            language = "";
> +            other = "";
> +          } // attrs.meta.identifiers.cpeParts or { };
> +          cpe =

I disagree. Such ambiguity would only make it harder to support a clean source of truth. If rsync doesn't use update field, we should specify this in its definition. Supporting all variations of all approaches is not feasible. Splitting out patch version from semantic versions seems good enough default as it covers many packages.
