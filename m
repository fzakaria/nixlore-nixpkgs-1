From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpa_supplicant/hostapd: 2.10 -> 2.11
Date: Sat, 27 Jul 2024 16:34:01 +0000
Message-ID: <330386.rc1693984676@nixpkgs.nixlore.dev>
In-Reply-To: <330386.rc1693963376@nixpkgs.nixlore.dev>
References: <330386@nixpkgs.nixlore.dev> <330386.rc1693963376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330386#discussion_r1693984676
X-GitHub-Login: thillux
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

I added a warning. Is lib.trivial.warn the right fn to call here?
