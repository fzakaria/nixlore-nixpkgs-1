From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Sun, 24 Mar 2024 14:24:07 +0000
Message-ID: <296284.rc1536829133@nixpkgs.nixlore.dev>
In-Reply-To: <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1536829133
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs.patch
> @@ -0,0 +1,137 @@
> [...]
> ++    # Adding this to the build rpath means we aren't forced to use
> ++    # `installCheckPhase` instead of `checkPhase` (i.e. binaries in the build
> ++    # dir, pre-install, will have the right rpath for LLVM).
> ++    #
> ++    # As noted in the differential above, an alternative solution is to have
> ++    # all rdeps of nixpkgs' LLVM (that use the AddLLVM.cmake machinery) set
> ++    # `CMAKE_INSTALL_RPATH`.
> ++    set(_build_rpath "\$ORIGIN/../${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})

```suggestion
+    set(_build_rpath "\$ORIGIN/../lib${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
```
