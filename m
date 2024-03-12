From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Tue, 12 Mar 2024 12:19:22 +0000
Message-ID: <290808.c1991523412@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1991523412
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About `--with-sysroot`, I can't find a path that would satisfy this test https://github.com/corretto/corretto-11/blob/develop/make/autoconf/basic.m4#L301

Using `"--with-sysroot=${darwin.apple_sdk.frameworks.Foundation}"` gets me close but there's no "System" directory in that path, so the test fails.

```
$ ls /nix/store/vd60gxr6sqqmrpajzdx8aly6fha951p9-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h 
/nix/store/vd60gxr6sqqmrpajzdx8aly6fha951p9-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h
```
