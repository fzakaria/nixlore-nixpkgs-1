From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: add python bindings
Date: Wed, 18 Oct 2023 22:23:21 +0000
Message-ID: <261150.rc1364623022@nixpkgs.nixlore.dev>
In-Reply-To: <261150.patch.b3858cb6b8da@nixpkgs.nixlore.dev>
References: <261150@nixpkgs.nixlore.dev> <261150.patch.b3858cb6b8da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261150#discussion_r1364623022
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -42,6 +43,10 @@ stdenv.mkDerivation {
>        --replace "LIBFIVE_STDLIB_DIR=$<TARGET_FILE_DIR:libfive-stdlib>" \
>                  "LIBFIVE_STDLIB_DIR=$out/lib"
> 
> +    substituteInPlace libfive/bind/python/CMakeLists.txt \
> +      --replace ' ''${PYTHON_SITE_PACKAGES_DIR}' \
> +                " $out/lib/python" \
> +

This may not be needed with `toPythonModule`
