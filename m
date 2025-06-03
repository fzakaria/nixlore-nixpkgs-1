From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] treewide: passthru outputBin as `bin`
Date: Tue, 03 Jun 2025 20:16:55 +0000
Message-ID: <410952.rc2124850764@nixpkgs.nixlore.dev>
In-Reply-To: <410952.rc2121297225@nixpkgs.nixlore.dev>
References: <410952@nixpkgs.nixlore.dev> <410952.rc2121297225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410952#discussion_r2124850764
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusb-compat/0.1.nix b/pkgs/development/libraries/libusb-compat/0.1.nix
> @@ -16,11 +16,12 @@ stdenv.mkDerivation rec {
> [...]
>    outputBin = "dev";
> +  passthru.bin = finalAttrs.finalPackage.${finalAttrs.outputBin}; # fixes lib.getExe
>  
>    src = fetchFromGitHub {
>      owner = "libusb";
>      repo = "libusb-compat-0.1";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

tested with `--check`
