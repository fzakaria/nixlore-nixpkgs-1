From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clazy
Date: Sat, 28 Dec 2024 06:27:50 +0000
Message-ID: <368734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368734
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

clazy build failure with LLVM 19

## Build log

Build Log
```
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j8 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
[  0%] Building CXX object CMakeFiles/ClazyPlugin.dir/cmake_pch.hxx.pch
In file included from <built-in>:1:
In file included from /build/source/build/CMakeFiles/ClazyPlugin.dir/cmake_pch.hxx:5:
/build/source/src/checkbase.h:99:73: error: non-virtual member function marked 'override' hides virtual member function
   99 |                             clang::SrcMgr::CharacteristicKind FileType) override;
      |                                                                         ^
/nix/store/npwajjf7cmqq7ij9ypqkgfmn54jfxwhp-clang-19.1.5-dev/include/clang/Lex/PPCallbacks.h:168:16: note: hidden overloaded virtual function 'clang::PPCallbacks::InclusionDirective' declared here: different number of parameters (11 vs 10)
  168 |   virtual void InclusionDirective(SourceLocation HashLoc,
      |                ^
1 error generated.                                                                                                                                                                                                   
make[2]: *** [CMakeFiles/ClazyPlugin.dir/build.make:77: CMakeFiles/ClazyPlugin.dir/cmake_pch.hxx.pch] Error 1
make[1]: *** [CMakeFiles/Makefile2:117: CMakeFiles/ClazyPlugin.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
error: builder for '/nix/store/h4cn2vxid138j2dy2ar6bjqidvabg978-clazy-1.12.drv' failed with exit code 2;
       last 25 log lines:
       >   Manually-specified variables were not used by the project:
       >
       >     BUILD_TESTING
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >     CMAKE_POLICY_DEFAULT_CMP0025
       >
       > 
       > -- Build files have been written to: /build/source/build
       > cmake: enabled parallel building
       > cmake: enabled parallel installing
       > Running phase: buildPhase
       > build flags: -j8 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
       > [  0%] Building CXX object CMakeFiles/ClazyPlugin.dir/cmake_pch.hxx.pch
       > In file included from <built-in>:1:
       > In file included from /build/source/build/CMakeFiles/ClazyPlugin.dir/cmake_pch.hxx:5:
       > /build/source/src/checkbase.h:99:73: error: non-virtual member function marked 'override' hides virtual member function
       >    99 |                             clang::SrcMgr::CharacteristicKind FileType) override;
       >       |                                                                         ^
       > /nix/store/npwajjf7cmqq7ij9ypqkgfmn54jfxwhp-clang-19.1.5-dev/include/clang/Lex/PPCallbacks.h:168:16: note: hidden overloaded virtual function 'clang::PPCallbacks::InclusionDirective' declared here: different number of parameters (11 vs 10)
       >   168 |   virtual void InclusionDirective(SourceLocation HashLoc,
       >       |                ^
       > 1 error generated.                                                                                                                                                                                          
       > make[2]: *** [CMakeFiles/ClazyPlugin.dir/build.make:77: CMakeFiles/ClazyPlugin.dir/cmake_pch.hxx.pch] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:117: CMakeFiles/ClazyPlugin.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/h4cn2vxid138j2dy2ar6bjqidvabg978-clazy-1.12.drv'.

```
## Additional context

This issue has been fixed in upstream: https://invent.kde.org/sdk/clazy/-/commit/dcf15ab3ece9f54e65a7cc11e8dcc5338960e866

Should consider upgrading to unstable version, or pinning to llvm 18

## Metadata

## Notify maintainers
@cadkin

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368734
