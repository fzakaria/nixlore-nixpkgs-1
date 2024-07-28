From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpa_supplicant/hostapd: 2.10 -> 2.11
Date: Sun, 28 Jul 2024 05:15:37 +0000
Message-ID: <330386.rc1694066191@nixpkgs.nixlore.dev>
In-Reply-To: <330386.rc1693963376@nixpkgs.nixlore.dev>
References: <330386@nixpkgs.nixlore.dev> <330386.rc1693963376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330386#discussion_r1694066191
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27763,9 +27763,7 @@ with pkgs;
>  
>    wpa_supplicant = callPackage ../os-specific/linux/wpa_supplicant { };
>  
> -  wpa_supplicant_ro_ssids = wpa_supplicant.override {
> -    readOnlyModeSSIDs = true;
> -  };
> +  wpa_supplicant_ro_ssids = wpa_supplicant;

This should be moved into `pkgs/top-level/aliases.nix`.
