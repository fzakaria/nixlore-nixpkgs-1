From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: init lsm option
Date: Mon, 14 Apr 2025 00:02:11 +0000
Message-ID: <395855.rc2041251521@nixpkgs.nixlore.dev>
In-Reply-To: <395855.rc2041241011@nixpkgs.nixlore.dev>
References: <395855@nixpkgs.nixlore.dev> <395855.rc2041241011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395855#discussion_r2041251521
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -200,10 +200,7 @@ in
>            sed '1,/\[qualifiers\]/d' $footer >> $out
>          '';
>  
> -    boot.kernelParams = [
> -      "apparmor=1"
> -      "security=apparmor"
> -    ];
> +    security.lsm = [ "apparmor" ];

Looking at the [Arch Wiki](https://wiki.archlinux.org/title/AppArmor) it seems to just recommend lsm=apparmor. However, I can't tell if they don't have to specify apparmor=1 because it's enabled in Kconfig. Seems like we should specify it to be safe.
