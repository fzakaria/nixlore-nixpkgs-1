From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bwa-mem2: fix compilation issue
Date: Tue, 11 Feb 2025 22:57:30 +0000
Message-ID: <380725.rc1951723757@nixpkgs.nixlore.dev>
In-Reply-To: <380725.patch.d6f2566ca967@nixpkgs.nixlore.dev>
References: <380725@nixpkgs.nixlore.dev> <380725.patch.d6f2566ca967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380725#discussion_r1951723757
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/safestringlib/package.nix b/pkgs/by-name/sa/safestringlib/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    sed -i 's/memset_s/memset8_s/g' safeclib/memset16_s.c
> +    sed -i 's/memset_s/memset8_s/g' safeclib/memset32_s.c
> +    sed -i 's/memset_s/memset8_s/g' safeclib/memset_s.c
> +    sed -i 's/memset_s/memset8_s/g' safeclib/wmemset_s.c
> +    sed -i 's/ memset_s/ memset8_s/g' unittests/*.c
> +    sed -i '/:test_wmemset_s.c/d' unittests/CMakeLists.txt
> +  '';
> +

```suggestion

  env.NIX_CFLAGS_COMPILE = toString (
    lib.optionals stdenv.hostPlatform.isDarwin [
      "-Wno-error=implicit-function-declaration"
    ]
  );

```
`safestringlib` is failing to build on darwin with:
```
/tmp/nix-build-safestringlib-1.2.0-unstable-2024-10-21.drv-0/source/unittests/test_wcscpy_s.c:289:5: error: call to undeclared function 'wmemset_s'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  289 |     wmemset_s(str1, L'x', 20);
      |     ^
