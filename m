From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Sun, 31 Aug 2025 20:40:29 +0000
Message-ID: <409797.rc2312619995@nixpkgs.nixlore.dev>
In-Reply-To: <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2312619995
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -634,6 +652,51 @@ let
> [...]
> +                  guessedParts = cpeParts // result.value;
> +                in
> +                optional (result.success && (hasAllCPEParts guessedParts)) {
> +                  cpeParts = guessedParts;
> +                  cpe = (makeCPE guessedParts);
> +                }
> +              ) possibleCPEPartsFuns;
> +          v1 = { inherit cpeParts cpe possibleCPEs; };

`          v1 = filterAttrsRecursive (n: v: v != null) {
`
should solve these nix-env problems?
