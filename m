From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17.llvm: remove origin variable
Date: Fri, 31 May 2024 04:35:36 +0000
Message-ID: <316071.r2089880266@nixpkgs.nixlore.dev>
In-Reply-To: <316071@nixpkgs.nixlore.dev>
References: <316071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316071#pullrequestreview-2089880266
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in this patch there seem to be places that are patching `$ORIGIN` that shouldn't.

eg:
```
+    set(_build_rpath "\$ORIGIN/../${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
+    set(_install_rpath "\$ORIGIN/../${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
```

the `_build_rpath` seems wrong, as i think that is to be able to run tests out of the build directory and be able to find the libs in `$ORIGIN/../lib` so the fact we are modifying it seems wrong. however, `_install_rpath` seems like it needs to be modified and can just be `set(_install_rpath ${extra_libdir})` or  `${LLVM_LIBRARY_DIR}` perhaps as i think that is what `${extra_libdir}` expands too.

i think this ~happened~ was fixed in llvm18 init.
