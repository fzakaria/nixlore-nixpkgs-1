From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Mon, 28 Jul 2025 13:38:35 +0000
Message-ID: <409797.rc2236521273@nixpkgs.nixlore.dev>
In-Reply-To: <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2236521273
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -623,6 +628,58 @@ let
> [...]
> +            else if attrs.meta.identifiers.cpeParts.vendor or null == null then
> +              [ ]
> +            else
> +              concatMap (
> +                f:
> +                let
> +                  result = f attrs.meta.identifiers.cpeParts.vendor attrs.version;
> +                  guessedParts = defaultCPEParts // attrs.meta.identifiers.cpeParts or { } // result.value;

Why does `result.value` override `attrs.meta`? Shouldn't it be the other way around?
