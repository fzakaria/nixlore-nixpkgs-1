From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flang,flang-rt: init for LLVM 21+
Date: Thu, 27 Mar 2025 01:28:50 +0000
Message-ID: <391942.c2756195249@nixpkgs.nixlore.dev>
In-Reply-To: <391942@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942#issuecomment-2756195249
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to follow up on some more of the comments, but primarily rebasing to pick up the change to link against `libMLIR.so`. Previously this was just linking in mlir statically.

I don't know if it's a regression, but I started having trouble with `mlir-tblgen` after rebasing. Specifically `MLIRConfig.cmake` would clobber any setting of `MLIR_TABLEGEN_EXE` even from flang's `cmakeFlags`, so it'd just make up nonsense paths when trying to tablegen headers. The additional mlir change fixes that, but we could do something on the flang side instead.
