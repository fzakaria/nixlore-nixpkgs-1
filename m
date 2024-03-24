From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Sun, 24 Mar 2024 14:44:05 +0000
Message-ID: <296284.r1956565476@nixpkgs.nixlore.dev>
In-Reply-To: <296284@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#pullrequestreview-1956565476
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `llvm/gnu-install-dirs.patch` is a little messed up (not from this change). the `_build_rpath` should not be changed. and the `_install_rpath` should just contain `${extra_libdir}`.

using `\$ORIGIN/../${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}` in the rpath doesn't make sense because that points to a nonexistent directory. and changing `_build_rpath` also doesn't make sense as this is the rpath needed to run tests out of the build directory.

I did not look at the changes in the git directory, but the files there should probably be aligned with the ones here.

I think that leaving libunwind as a separate  component is a mistake as it is no longer supported. i think it should be combined into libcxx as it is coupled to libcxxabi i believe. have to look at this a little more tho.
