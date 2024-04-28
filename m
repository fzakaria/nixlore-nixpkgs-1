From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sun, 28 Apr 2024 22:16:47 +0000
Message-ID: <307184.rc1582419756@nixpkgs.nixlore.dev>
In-Reply-To: <307184.patch.767598a9fef9@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev> <307184.patch.767598a9fef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#discussion_r1582419756
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -123,9 +129,28 @@ stdenv.mkDerivation (rec {
> [...]
> +      create libcxx.a
> +      addlib $scratch/libcxx.a
> +      addlib $scratch/libcxxabi.a
> +      save
> +      end
> +    MRI
> +      mv libcxx.a $out/lib/libc++.a
> +      rm -rf $scratch

this can be simplified to:
```suggestion
     $AR -M <<MRI
        create $out/lib/libc++.a
        addlib $out/lib/libc++.a
        addlib $libcxxabi
        save
        end
    MRI
```
`ar` in newer versions of binutils can handle `+`.  (i initially was testing with ar from binutils 2.38 which can't handle `+`).

also. note that gnu binutils adds objects to the archive in LIFO order, so when you look at the result `ar t result/lib/libc++.a` the objects will be reversed. this can be fixed, if desired, by adding an additional mri script.
```bash
      $AR -M <<MRI
        create $out/lib/libc++.a
        addlib $out/lib/libc++.a
        save
        end
    MRI
```
this is what is done in the diff embedded in  https://github.com/NixOS/nixpkgs/pull/307184#issuecomment-2080457122
