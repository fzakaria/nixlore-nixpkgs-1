From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Fri, 29 Mar 2024 00:20:43 +0000
Message-ID: <287609.rc1543881641@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1543136797@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1543136797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1543881641
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,417 @@
> [...]
> +        dependencies = lib.concatMapStrings (
> +          dep:
> +          let
> +            replacement = getReplacement newPackages dep;
> +          in
> +          lib.optionalString (
> +            dep != replacement
> +          ) "s|${lib.escapeRegex dep.outPath}|${lib.escapeRegex replacement.outPath}|g;"

The solution I am pursuing is setting `__structuredAttrs = true;`, which will serialized the attributes as JSON and set them as associative arrays in bash. That lets me avoid parsing the values using `passAsFile`. For replacements, I’m just using `substituteInPlace` iteratively over the `replacements` associative array.
