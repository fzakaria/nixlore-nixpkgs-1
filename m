From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad-vpn: 2024.6 -> 2024.7
Date: Sat, 30 Nov 2024 16:03:24 +0000
Message-ID: <356825.rc1864307041@nixpkgs.nixlore.dev>
In-Reply-To: <356825.rc1864305698@nixpkgs.nixlore.dev>
References: <356825@nixpkgs.nixlore.dev> <356825.rc1864305698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356825#discussion_r1864307041
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
> @@ -138,7 +138,8 @@ stdenv.mkDerivation {
>      changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${version}/CHANGELOG.md";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.gpl3Only;
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    platforms = platforms.unix ;
> +    badPlatforms = platforms.darwin;

I'm not sure either, someone would have to run an eval but the patterns way is the more correct way I think.
