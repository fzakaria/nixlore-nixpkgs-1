From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Fri, 22 Nov 2024 14:57:04 +0000
Message-ID: <357744.c2493949568@nixpkgs.nixlore.dev>
In-Reply-To: <357744@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744#issuecomment-2493949568
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Consider updating release-cross.nix to build ucrt including haskell stuff!

That's fine with me, but I wonder if we should take hydra resources for something which is still broken in several ways.
1. TH
2. building haskell executables
3. running executables
```
$ wine $(nix-build -A pkgsCross.ucrt64.hello)/bin/hello
009c:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
009c:err:plugplay:enumerate_new_device Unable to install a function driver for device L"WINEBUS\\VID_845E&PID_0001\\0&0000&0&0".
009c:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
009c:err:plugplay:enumerate_new_device Unable to install a function driver for device L"WINEBUS\\VID_845E&PID_0002\\0&0000&0&0".
wine: failed to open "/nix/store/r0n87ripkcrmq8qyn794gv99xvcysr5q-hello-x86_64-w64-mingw32-2.12.1/bin/hello": c0000135
```
 
On the other hand, having regression testing prevents things from getting more broken again
