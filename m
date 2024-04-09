From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cling: 0.9 -> 1.0
Date: Tue, 09 Apr 2024 04:24:01 +0000
Message-ID: <284865.c2044124956@nixpkgs.nixlore.dev>
In-Reply-To: <284865@nixpkgs.nixlore.dev>
References: <284865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284865#issuecomment-2044124956
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So `useLLVMLibcxx` doesn't look so good on Linux.

At least on `aarch64-linux`, no it's not good at all.



> What if we replaced `x86_64-unknown-linux-gnu` with `${stdenv.hostPlatform.config}` in the expression, while keeping `useLLVMLibcxx` disabled on Linux?

Amazing, it works.
```
$ ./result/bin/cling

****************** CLING ******************
* Type C++ code and press enter to run it *
*             Type .q to exit             *
*******************************************
[cling]$
```
