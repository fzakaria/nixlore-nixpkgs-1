From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: 7.0.10 -> 8.0.1
Date: Sat, 24 Feb 2024 13:18:04 +0000
Message-ID: <291134.rc1501461385@nixpkgs.nixlore.dev>
In-Reply-To: <291134.patch.9d285ecd8356@nixpkgs.nixlore.dev>
References: <291134@nixpkgs.nixlore.dev> <291134.patch.9d285ecd8356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291134#discussion_r1501461385
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -92,11 +96,8 @@ stdenv.mkDerivation rec {
> [...]
>      "-DOCC_INCLUDE_DIR=${opencascade-occt}/include/opencascade"
> -  ]
> -  ++ optionals (stable) [
> -    # https://gitlab.com/kicad/code/kicad/-/issues/12491
> -    # should be resolved in the next major? release
> -    "-DCMAKE_CTEST_ARGUMENTS='--exclude-regex;qa_eeschema'"
> +    # 2 failures
> +    "-DCMAKE_CTEST_ARGUMENTS='--exclude-regex;qa_spice'"

Should we not preserve the ticket reference or is these distinct failures? Is there an upstream ticket, if so?
