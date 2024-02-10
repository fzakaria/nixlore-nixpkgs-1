From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Sat, 10 Feb 2024 15:58:08 +0000
Message-ID: <286522.rc1485180532@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1485177691@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1485177691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1485180532
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -848,9 +857,7 @@ let
>              order = "user,group,default";
>              debug = true;
>            }; }
> -          { name = "kwallet5"; enable = cfg.enableKwallet; control = "optional"; modulePath = "${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so"; settings = {
> -            kwalletd = "${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5";
> -          }; }
> +          { name = "kwallet"; enable = cfg.kwallet.enable; control = "optional"; modulePath = "${cfg.kwallet.package}/lib/security/pam_kwallet5.so"; }

May I also suggest using the opportunity of adding the `security.pam.services.*.kwallet` sub-attrset, to add an option (or do it unconditionally) to include `auto_start force_run` settings to `session` , needed for kwallet integration to work with startx/startplasma-wayland-from-terminal/sddm-less launch?
