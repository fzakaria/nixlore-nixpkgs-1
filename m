From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: remove `stubdomains` #TODO note
Date: Thu, 19 Sep 2024 22:17:55 +0000
Message-ID: <343111.rc1767660606@nixpkgs.nixlore.dev>
In-Reply-To: <343111.rc1767604581@nixpkgs.nixlore.dev>
References: <343111@nixpkgs.nixlore.dev> <343111.rc1767604581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343111#discussion_r1767660606
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/update.sh b/pkgs/applications/virtualization/xen/update.sh
> @@ -92,13 +103,42 @@ for version in "${supportedVersions[@]}"; do
> [...]
> +    echo -e -n "  \e[1;36mzlib\e[0m..."
> +    zlibHash="$(nix store prefetch-file https://xenbits.xenproject.org/xen-extfiles/zlib-$zlibVersion.tar.gz --json 2> /dev/null | sed 's/{"hash":"//g' | sed s/'","storePath":".*'//g)"
> +    echo "done!"
> +
>      cd "$xenPath"
>  
> -    echo -e "\nFound the following revisions:\n  \e[1;32mXen\e[0m:     \e[1;33m$finalVersion\e[0m (\e[1;33m$hash\e[0m)\n  \e[1;36mQEMU\e[0m:    \e[1;33m$finalQEMUVersion\e[0m (\e[1;33m$qemuHash\e[0m)\n  \e[1;36mSeaBIOS\e[0m: \e[1;33m$finalSeaBIOSVersion\e[0m (\e[1;33m$seaBIOSHash\e[0m)\n  \e[1;36mOVMF\e[0m:    \e[1;33m$ovmfVersion\e[0m (\e[1;33m$ovmfHash\e[0m)\n  \e[1;36miPXE\e[0m:    \e[1;33m$ipxeVersion\e[0m (\e[1;33m$ipxeHash\e[0m)"
> +    echo -e "\nFound the following revisions:\n  \e[1;32mXen\e[0m:     \e[1;33m$finalVersion\e[0m (\e[1;33m$hash\e[0m)\n  \e[1;36mQEMU\e[0m:    \e[1;33m$finalQEMUVersion\e[0m (\e[1;33m$qemuHash\e[0m)\n  \e[1;36mSeaBIOS\e[0m: \e[1;33m$finalSeaBIOSVersion\e[0m (\e[1;33m$seaBIOSHash\e[0m)\n  \e[1;36mOVMF\e[0m:    \e[1;33m$ovmfVersion\e[0m (\e[1;33m$ovmfHash\e[0m)\n  \e[1;36mMiniOS\e[0m:  \e[1;33m$finalMiniOSVersion\e[0m (\e[1;33m$miniOSHash\e[0m)\n  \e[1;36miPXE\e[0m:    \e[1;33m$ipxeVersion\e[0m (\e[1;33m$ipxeHash\e[0m)\n\n  \e[1;32mextFiles\e[0m:\n  \e[1;36mgmp\e[0m:          \e[1;33m$gmpVersion\e[0m  (\e[1;33m$gmpHash\e[0m)\n  \e[1;36mlwip\e[0m:         \e[1;33m$lwipVersion\e[0m  (\e[1;33m$lwipHash\e[0m)\n  \e[1;36mnewlib\e[0m:       \e[1;33m$newlibVersion\e[0m (\e[1;33m$newlibHash\e[0m)\n  \e[1;36mpciutils\e[0m:     \e[1;33m$pciutilsVersion\e[0m  (\e[1;33m$pciutilsHash\e[0m)\n  \e[1;36mpolarssl\e[0m:     \e[1;33m$polarsslVersion\e[0m  (\e[1;33m$polarsslHash\e[0m)\n  \e[1;36mtpm_emulator\e[0m: \e[1;33m$tpm_emulatorVersion\e[0m  (\e[1;33m$tpm_emulatorHash\e[0m)\n  \e[1;36mzlib\e[0m:         \e[1;33m$zlibVersion\e[0m  (\e[1;33m$zlibHash\e[0m)"

That script is an absolute mess. It really needs a complete refactoring, as it was only supposed to be a quick hacky way to generate Xen versions.

That said, done.
