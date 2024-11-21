From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package Bitwarden desktop for macOS
Date: Thu, 21 Nov 2024 05:57:57 +0000
Message-ID: <303417.rc1851404212@nixpkgs.nixlore.dev>
In-Reply-To: <303417.rc1561830446@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev> <303417.rc1561830446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417#discussion_r1851404212
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -1,199 +1,20 @@
> [...]
>      homepage = "https://bitwarden.com";
> -    license = lib.licenses.gpl3;
> -    maintainers = with lib.maintainers; [ amarshall kiwi ];
> +    description = "A secure and free password manager for all of your devices";
> +    license = licenses.gpl3;
>      platforms = [ "x86_64-linux" ];
>      mainProgram = "bitwarden";
> +    maintainers = with lib.maintainers; [ amarshall kiwi ];

@amarshall I'm willing to maintain the Darwin version that build from source rather than binaryNativeCode.
@Hjdskes Maybe you can move sourceProvenance: binaryNativeCode to a new package `bitwarden-desktop-bin`?

Such as [vlc](https://search.nixos.org/packages?channel=unstable&show=vlc&from=0&size=50&sort=relevance&type=packages&query=vlc) and [vlc-bin](https://search.nixos.org/packages?channel=unstable&show=vlc-bin&from=0&size=50&sort=relevance&type=packages&query=vlc-bin).

This is an explanation for the naming: https://unix.stackexchange.com/a/543025/238630
