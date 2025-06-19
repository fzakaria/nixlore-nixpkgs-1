From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Thu, 19 Jun 2025 14:59:45 +0000
Message-ID: <409797.rc2157231583@nixpkgs.nixlore.dev>
In-Reply-To: <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2157231583
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -623,6 +628,50 @@ let
> [...]
> +                version = elemAt versionMatch 0;
> +                update = elemAt versionMatch 1;
> +              };
> +          cpeParts = {
> +            vendor = null;
> +            product = attrs.pname or null;
> +            inherit (versionParts) version update;
> +            edition = "";

```suggestion
            edition = "*";
```
i would suggest to make all of the non-frequent-used fields `*` by default, to match everything once unspecified. So you do not have the burden to do additional matchings

- edition
- sw_edition
- target_sw
- target_hw
- language
- other
