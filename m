From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdigidoc: 4.6.0 -> 4.7.0
Date: Sun, 30 Mar 2025 16:44:49 +0000
Message-ID: <394662.rc2020198560@nixpkgs.nixlore.dev>
In-Reply-To: <394662.patch.ec015518a5de@nixpkgs.nixlore.dev>
References: <394662@nixpkgs.nixlore.dev> <394662.patch.ec015518a5de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394662#discussion_r2020198560
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/qdigidoc/default.nix b/pkgs/tools/security/qdigidoc/default.nix
> @@ -56,6 +53,14 @@ mkDerivation rec {
>      qtsvg
>    ];
>  
> +  cmakeFlags = [
> +    # If not provided before the build, qdigidoc tries to download a TSL list during the build.
> +    # We pass it in via TSL_URL, fetched from https://ec.europa.eu/tools/lotl/eu-lotl.xml.
> +    "-DTSL_URL=file://${./eu-lotl.xml}"
> +    # also expects config.{pub,rsa}

That comment does not make clear how CMake itself substitues the suffix, i.e. expects all `config.*` with the same basename in one directory in order to fetch them all.

https://github.com/openbsd/ports/blob/8f725c7cb1dfa3238f1f220fe5c7e20bfe8bc928/security/qdigidoc4/Makefile#L28
