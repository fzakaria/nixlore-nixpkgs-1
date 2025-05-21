From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golly: fix build on darwin
Date: Wed, 21 May 2025 21:50:37 +0000
Message-ID: <409514.c2899329443@nixpkgs.nixlore.dev>
In-Reply-To: <409514@nixpkgs.nixlore.dev>
References: <409514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409514#issuecomment-2899329443
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok it fails now:
```
❯ nix build .#golly --keep-failed --rebuild
note: keeping build directory '/private/tmp/nix-build-golly-4.3.drv-2'
error: builder for '/nix/store/gvzaqsac4bc30az1xd7nnwzgbkcdniwj-golly-4.3.drv' failed with exit code 2;
       last 25 log lines:
       > cc -O2 -Wall -Wextra -DLUA_USE_MACOSX -arch arm64 -arch x86_64 -mmacosx-version-min=10.11   -c -o lutf8lib.o lutf8lib.c
       > clang: warning: argument unused during compilation: '-L/nix/store/w41ks2baj649algkjnbh9746cprrnr1k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework/Versions/Current/Libraries' [-Wunused-command-line-argument]
       > cc -O2 -Wall -Wextra -DLUA_USE_MACOSX -arch arm64 -arch x86_64 -mmacosx-version-min=10.11   -c -o loadlib.o loadlib.c
       > clang: warning: argument unused during compilation: '-L/nix/store/w41ks2baj649algkjnbh9746cprrnr1k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework/Versions/Current/Libraries' [-Wunused-command-line-argument]
       > clang: warning: argument unused during compilation: '-L/nix/store/w41ks2baj649algkjnbh9746cprrnr1k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework/Versions/Current/Libraries' [-Wunused-command-line-argument]
       > cc -O2 -Wall -Wextra -DLUA_USE_MACOSX -arch arm64
```
