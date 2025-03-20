From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.0-rc3 -> 20.1.1
Date: Thu, 20 Mar 2025 00:58:30 +0000
Message-ID: <387155.rc2004578857@nixpkgs.nixlore.dev>
In-Reply-To: <387155.rc2003593701@nixpkgs.nixlore.dev>
References: <387155@nixpkgs.nixlore.dev> <387155.rc2003593701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387155#discussion_r2004578857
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

Yeah, that comment was from still figuring out what exactly could fix it. Reclarified it with the correct info.
