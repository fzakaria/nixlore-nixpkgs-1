From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Tue, 04 Feb 2025 18:44:05 +0000
Message-ID: <365493.rc1941720275@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1941607967@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1941607967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1941720275
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -1,81 +1,147 @@
> [...]
> +  systemd,
> +  versionCheckHook,
> +  zlib,
> +  zstd,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation rec {

Swapped back.
