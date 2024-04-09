From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cling: 0.9 -> 1.0
Date: Tue, 09 Apr 2024 03:56:51 +0000
Message-ID: <284865.c2044104749@nixpkgs.nixlore.dev>
In-Reply-To: <284865@nixpkgs.nixlore.dev>
References: <284865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284865#issuecomment-2044104749
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I get even more interesting errors with that option enabled:
```
$ ./result/bin/cling
Warning in cling::IncrementalParser::CheckABICompatibility():
  Failed to extract C++ standard library version.
In file included from input_line_3:1:
/nix/store/nrqmhzgg3wfnqf2qrqdrl6mbss3lfp9w-libcxx-13.0.1/lib/libc++.so:1:1: error: C++ requires a type specifier for all declarations
INPUT(libc++.so.1 -lc++abi)
^
/nix/store/nrqmhzgg3wfnqf2qrqdrl6mbss3lfp9w-libcxx-13.0.1/lib/libc++.so:1:7: error: use of undeclared identifier 'libc'
INPUT(libc++.so.1 -lc++abi)
      ^
/nix/store/nrqmhzgg3wfnqf2qrqdrl6mbss3lfp9w-libcxx-13.0.1/lib/libc++.so:1:28: error: expected ';' after top level declarator
INPUT(libc++.so.1 -lc++abi)
                           ^
                           ;

****************** CLING ******************
* Type C++ code and press enter to run it *
*             Type .q to exit             *
*******************************************
[cling]$
```
