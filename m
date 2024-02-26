From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: 7.0.10 -> 8.0.1
Date: Mon, 26 Feb 2024 16:54:09 +0000
Message-ID: <291134.rc1502985322@nixpkgs.nixlore.dev>
In-Reply-To: <291134.rc1501461385@nixpkgs.nixlore.dev>
References: <291134@nixpkgs.nixlore.dev> <291134.rc1501461385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291134#discussion_r1502985322
X-GitHub-Login: evils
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

[issue reported upstream](https://gitlab.com/kicad/code/kicad/-/issues/17133)
replaced comment with link to that
