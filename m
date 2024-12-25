From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hostapd: remove CCMP from recommended ciphers
Date: Wed, 25 Dec 2024 11:02:00 +0000
Message-ID: <367464.rc1897319649@nixpkgs.nixlore.dev>
In-Reply-To: <367464.patch.8b193d75ac4d@nixpkgs.nixlore.dev>
References: <367464@nixpkgs.nixlore.dev> <367464.patch.8b193d75ac4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367464#discussion_r1897319649
X-GitHub-Login: misuzu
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

This looks like a potential breaking change and deserves a release notes entry
