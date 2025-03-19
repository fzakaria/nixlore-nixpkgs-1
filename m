From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.0-rc3 -> 20.1.1
Date: Wed, 19 Mar 2025 17:39:14 +0000
Message-ID: <387155.rc2003906558@nixpkgs.nixlore.dev>
In-Reply-To: <387155.rc2003593701@nixpkgs.nixlore.dev>
References: <387155@nixpkgs.nixlore.dev> <387155.rc2003593701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387155#discussion_r2003906558
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -352,12 +352,19 @@ stdenv.mkDerivation (finalAttrs: {
>      ] ++ [
>        "-DLLVM_TABLEGEN=${buildLlvmTools.tblgen}/bin/llvm-tblgen"
>      ];
> +
> +    triple =
> +      if stdenv.hostPlatform.isDarwin && lib.versionAtLeast release_version "20" then
> +        # arch + platform would be a double, JIT tests using llc expect a triple.

It no longer is, the test suite has been changed to assert. I discussed this with the author of the change and they said that it should only be `arm64` for 64-bit ARM.
