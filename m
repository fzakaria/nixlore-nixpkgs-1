From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: limit no-omit-leaf-frame-pointer to supported platforms
Date: Tue, 03 Jun 2025 18:17:26 +0000
Message-ID: <413673.rc2124586877@nixpkgs.nixlore.dev>
In-Reply-To: <413673.rc2124579067@nixpkgs.nixlore.dev>
References: <413673@nixpkgs.nixlore.dev> <413673.rc2124579067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413673#discussion_r2124586877
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -805,8 +805,18 @@ stdenvNoCC.mkDerivation {
> [...]
> +      echo " -fno-omit-frame-pointer " >> $out/nix-support/cc-cflags-before
>      ''
> +    +
> +      optionalString
> +        (
> +          targetPlatform.isx86_64
> +          || targetPlatform.isAarch64
> +          || (targetPlatform.isRiscV && versionAtLeast ccVersion "15.1")

It refers to both 32-bit and 64-bit. Clang should handle it just fine. Though, idk if RV32 supports this but there's a good chance. I'd say just spin up a cross build and see if the compiler takes it.
