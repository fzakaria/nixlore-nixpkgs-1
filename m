From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eigenpy: run unit tests
Date: Fri, 02 May 2025 19:52:55 +0000
Message-ID: <395037.rc2072083085@nixpkgs.nixlore.dev>
In-Reply-To: <395037.patch.d5072052afd8@nixpkgs.nixlore.dev>
References: <395037@nixpkgs.nixlore.dev> <395037.patch.d5072052afd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395037#discussion_r2072083085
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
> @@ -31,6 +31,7 @@ buildPythonPackage rec {
>  
>    cmakeFlags = [
>      "-DINSTALL_DOCUMENTATION=ON"

Building this package shows a lot of
```
eigenpy> /nix/store/bhlxbydiiasxicqxyd3vzh502dx421ql-cmake-3.31.6/bin/ctest --force-new-ctest-process 
eigenpy> sh: dot: command not found // <--- this x100
```
is it of interest to add `graphviz` to an `*inputs`? Doxygen requests it [here](https://github.com/stack-of-tasks/eigenpy/blob/a1c8ee5cfdebafaf1af8dc959f880b44bc0f7323/doc/Doxyfile.extra.in#L33) but I don't know why the output appears when the tests are run. (It could also be that nixpkgs-review is building docs for one package and testing the other package, leading to their output interleaving)
