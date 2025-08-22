From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Fri, 22 Aug 2025 12:51:10 +0000
Message-ID: <409797.rc2293650834@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2236521273@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2236521273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2293650834
X-GitHub-Login: YorikSar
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

I've added a comment about that. We can't pick what user has provided and what came from defaults, so we can't inject `result.value` between them.
