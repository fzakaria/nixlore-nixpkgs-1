From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_git: remove
Date: Sat, 25 Nov 2023 22:07:00 +0000
Message-ID: <269994.rc1405244197@nixpkgs.nixlore.dev>
In-Reply-To: <269994.patch.b84c55eba8ca@nixpkgs.nixlore.dev>
References: <269994@nixpkgs.nixlore.dev> <269994.patch.b84c55eba8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269994#discussion_r1405244197
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/libcxxabi/default.nix b/pkgs/development/compilers/llvm/git/libcxxabi/default.nix
> @@ -1,125 +0,0 @@
> [...]
> -      ${stdenv.cc.targetPrefix}install_name_tool -id $installName $file
> -
> -      # cc-wrapper passes '-lc++abi' to all c++ link steps, but that causes
> -      # libcxxabi to sometimes link against a different version of itself.
> -      # Here we simply make that second reference point to ourselves.
> -      for other in $(${stdenv.cc.targetPrefix}otool -L $file | awk '$1 ~ "/libc\\+\\+abi" { print $1 }'); do
> -        ${stdenv.cc.targetPrefix}install_name_tool -change $other $installName $file
> -      done

This change is missing from 15 but in https://github.com/NixOS/nixpkgs/pull/194634 

> https://github.com/NixOS/nixpkgs/pull/185766
> verify still needed; add a regression passthru test?

>    appears to be no longer needed; libc++abi.so didn't seem to be linked against older libc++abi on non-darwin anyways (where the default stdenv wasn't LLVM based) and now we unconditionally use the clang from the same package set which has libcxx set to null and thus [doesn't try to link in any libc++abi](https://github.com/Itaros/nixpkgs/blob/b060076e21257cd46b5bf8e83e1c3efa61187a76/pkgs/build-support/cc-wrapper/default.nix#L374-L378)
