From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:51:54 +0000
Message-ID: <346043.rc1786266984@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.3e5acdacdd54@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.3e5acdacdd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786266984
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -84,16 +84,21 @@ stdenv.mkDerivation ({
> [...]
> +      # be able to #include <assert.h> in the first place; perhaps it's in the
> +      # wrong, or perhaps there is a way to provide an assert.h.
> +      "-Wno-error=implicit-function-declaration"
> +    ]);
> +  } // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.cc.targetPrefix != "") {
> +    # Work around clang’s trying to invoke unprefixed-ld when `-target` is passed.
> +    NIX_CFLAGS_LINK = "--ld-path=${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}ld";
> +  };

Do we want to conditionalize this on cross or just pass it unconditionally in preparation for a world where everything is cross?
