From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Tue, 01 Jul 2025 14:12:01 +0000
Message-ID: <409797.rc2177712940@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2157231583@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2157231583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2177712940
X-GitHub-Login: YorikSar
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

I've replaced all with `*` now. It seems this is the way to go by the specification after all.
