From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Thu, 03 Oct 2024 13:35:51 +0000
Message-ID: <344665.c2391441556@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2391441556
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully built a Linux kernel with LTO! :tada: 

If someone wants to try:

```nix
let
  pkgs = import ./. {};
  lib = pkgs.lib;

  pkgsLLVM = pkgs.pkgsLLVM;
in {
  linux_llvm_lto = pkgsLLVM.linux_latest.override {
    structuredExtraConfig = with lib.kernel; {
      LTO_CLANG_FULL = yes;
    };
  };
}
```
