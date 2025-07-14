From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Mon, 14 Jul 2025 21:13:24 +0000
Message-ID: <420575.rc2205841404@nixpkgs.nixlore.dev>
In-Reply-To: <420575.rc2205823493@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.rc2205823493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2205841404
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -714,6 +716,15 @@ let
> [...]
> +      preserveMetaFields ? [
> +        "name"
> +        "pname"
> +        "version"
> +        "license"
> +        "vendor"
> +        "cpe"
> +        "mainProgram"

We probably also have the opposite granularity problem, where one `meta.json` isn't sufficient for describing large store paths, for example a link farm, or (worse) a store path with combined content that's not linked but copied.
