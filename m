From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.11.0 -> 2.11.3
Date: Sat, 04 May 2024 15:42:45 +0000
Message-ID: <309042.rc1590008187@nixpkgs.nixlore.dev>
In-Reply-To: <309042.patch.b413c925a0fd@nixpkgs.nixlore.dev>
References: <309042@nixpkgs.nixlore.dev> <309042.patch.b413c925a0fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309042#discussion_r1590008187
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
> @@ -118,6 +120,8 @@ stdenv'.mkDerivation (finalAttrs: {
>  
>    cmakeFlags = [
>      (lib.cmakeOptionType "filepath" "CMAKE_INSTALL_SYSCONFDIR" "${placeholder "out"}/etc")
> +    (lib.cmakeOptionType "filepath" "CUSTOM_PCI_IDS_PATH" "${hwdata}/share/hwdata/pci.ids")

looks like we're only including hwdata in build inputs for linux atm, can move that to the linux section with libdrm too... 

EDIT: Its in linux only section because fastfetch only uses it for gpu detection on linux.
https://github.com/search?q=repo%3Afastfetch-cli%2Ffastfetch%20hwdata&type=code
