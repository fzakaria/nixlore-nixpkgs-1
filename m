From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cling: 0.9 -> 1.0
Date: Tue, 09 Apr 2024 03:38:24 +0000
Message-ID: <284865.c2044093920@nixpkgs.nixlore.dev>
In-Reply-To: <284865@nixpkgs.nixlore.dev>
References: <284865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284865#issuecomment-2044093920
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ ./result/bin/cling
> In file included from input_line_1:1:
> /nix/store/8y16aj4mk0rbck2hlg538322d5r1gi7m-gcc-13.2.0/include/c++/13.2.0/new:40:10: fatal error: 'bits/c++config.h' file not found
> #include <bits/c++config.h>
>          ^~~~~~~~~~~~~~~~~~
> Warning in cling::IncrementalParser::CheckABICompatibility():
>   Failed to extract C++ standard library version.
> Replaced symbol atexit cannot be found in JIT!
> Replaced symbol at_quick_exit cannot be found in JIT!
> 
> ****************** CLING ******************
> * Type C++ code and press enter to run it *
> *             Type .q to exit             *
> *******************************************
> [cling]$
> ```
>
> Builds fine on my M1 Pro under NixOS, but these errors are concerning. Though I don't know anything about cling but these errors still concern me.

Looks like enabling `useLLVMLibcxx` on darwin should fix the issue? Something GCC-related is always strange on darwin.
