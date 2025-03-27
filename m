From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flang,flang-rt: init for LLVM 21+
Date: Thu, 27 Mar 2025 02:04:05 +0000
Message-ID: <391942.c2756270780@nixpkgs.nixlore.dev>
In-Reply-To: <391942@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942#issuecomment-2756270780
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running into
> 
> https://github.com/NixOS/nixpkgs/blob/5a72bdd9267b469b8c6b46206e1da5893a1234d8/pkgs/development/compilers/llvm/common/mlir/default.nix#L75-L76
> 
> ?

No, something different than what you were seeing in https://github.com/NixOS/nixpkgs/pull/387155#issuecomment-2735197921 - that was originally what I was hitting when I posted this commit https://github.com/NixOS/nixpkgs/pull/390756/commits/e3f1e70eaf55b86f18027810fac288f90f0b323d - for whatever reason convincing it to emit a dylib also cleans that up.

In this PR's case it's the `MLIRConfig.cmake` clobbering whatever we pass as `MLIR_TABLEGEN_EXE`, setting it to just `mlir-tblgen` and eventually making ninja fail to find a nonsense path: `ninja: error: 'include/flang/Optimizer/Dialect/CUF/Attributes/mlir-tblgen', needed by 'include/flang/Optimizer/Dialect/CUF/Attributes/CUFEnumAttr.h.inc', missing and no known rule to make it`

* also forgot to mention I tested this with `NIXPKGS_ALLOW_BROKEN=1` to ignore the MLIR broken status - might be safe to remove it now, but I didn't do testing beyond using flang
