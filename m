From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hostapd: remove CCMP from recommended ciphers
Date: Wed, 25 Dec 2024 15:22:27 +0000
Message-ID: <367464.rc1897403105@nixpkgs.nixlore.dev>
In-Reply-To: <367464.rc1897319649@nixpkgs.nixlore.dev>
References: <367464@nixpkgs.nixlore.dev> <367464.rc1897319649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367464#discussion_r1897403105
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -906,7 +904,7 @@ in {
>                    bssCfg = bssSubmod.config;
>                    pairwiseCiphers =
>                      concatStringsSep " " (unique (bssCfg.authentication.pairwiseCiphers
> -                      ++ optionals bssCfg.authentication.enableRecommendedPairwiseCiphers ["CCMP" "CCMP-256" "GCMP" "GCMP-256"]));
> +                      ++ optionals bssCfg.authentication.enableRecommendedPairwiseCiphers ["CCMP" "GCMP" "GCMP-256"]));

I don't think this is breaking, since CCMP (not CCMP-256) support is mandated by the wifi spec. So unless someone explicitly disabled CCMP on a device it'd just fall back to CCMP. But adding a release note won't hurt.
