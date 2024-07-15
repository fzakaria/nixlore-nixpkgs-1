From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Mon, 15 Jul 2024 07:31:07 +0000
Message-ID: <327052.rc1677413970@nixpkgs.nixlore.dev>
In-Reply-To: <327052.patch.c556717c4442@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev> <327052.patch.c556717c4442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#discussion_r1677413970
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
> @@ -43,6 +43,13 @@ let common = { version, sha256, patches ? [ ], tag ? "z3" }:
> [...]
>        mkdir -p $OCAMLFIND_DESTDIR/stublibs
> +    '' + optionalString ((versionAtLeast python.version "3.12") && (versionOlder version "4.8.14")) ''
> +      # See https://github.com/Z3Prover/z3/pull/5729. This is a specialization of this patch for 4.8.5.
> +      for file in scripts/mk_util.py src/api/python/CMakeLists.txt; do
> +        substituteInPlace "$file" \
> +          --replace-fail 'distutils.sysconfig.get_python_lib()' "sysconfig.get_path('purelib')" \
> +          --replace-fail 'distutils.sysconfig' 'sysconfig'
> +      done

Another option I see is to set CMAKE_INSTALL_PYTHON_PKG_DIR to the sitePackages directory (see: https://github.com/Z3Prover/z3/pull/5729/files#diff-03fa5bcf870844dbf2dc0a66027112e4f0ff0dd5c5cd5a7f946b1567b240be37L98-L121), but we'd still have to do this substituteInPlace for mk_util.py on pre-4.8.14 Z3 and we'd rebuild every z3 version instead of just pre-4.8.14.
