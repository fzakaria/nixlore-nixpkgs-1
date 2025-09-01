From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Mon, 01 Sep 2025 06:02:36 +0000
Message-ID: <409797.rc2312964890@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2312619995@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2312619995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2312964890
X-GitHub-Login: YorikSar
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

It would, but it's better to not add `null` values there in the first place instead. `filterAttrsRecursive` is quite expensive to run for each derivation.
