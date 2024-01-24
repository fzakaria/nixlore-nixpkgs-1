From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: drop LLVM11
Date: Wed, 24 Jan 2024 23:04:06 +0000
Message-ID: <283591.c1909063297@nixpkgs.nixlore.dev>
In-Reply-To: <283591@nixpkgs.nixlore.dev>
References: <283591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283591#issuecomment-1909063297
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please be aware that if you remove LLVM 11, you will need to disable Terra on Linux ARM due to this outstanding issue: [terralang/terra#597](https://github.com/terralang/terra/issues/597)
>
> On every system other than Linux ARM, Terra can go up to LLVM 17 if needed, but the Linux ARM bug keeps that platform on LLVM 11.

the build fails when trying to compile with an llvm above 13. eg, with llvm16
<pre>
CMake Error at src/CMakeLists.txt:229 (target_link_libraries):
  Target "TerraLibraryShared" links to:

    FFI::ffi

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

CMake Error at src/CMakeLists.txt:345 (target_link_libraries):
  Target "TerraExecutable" links to:

    FFI::ffi

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.
</pre>
