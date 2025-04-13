From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: init lsm option
Date: Sun, 13 Apr 2025 23:49:13 +0000
Message-ID: <395855.rc2041247996@nixpkgs.nixlore.dev>
In-Reply-To: <395855.rc2041241011@nixpkgs.nixlore.dev>
References: <395855@nixpkgs.nixlore.dev> <395855.rc2041241011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395855#discussion_r2041247996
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

Sounds good. As pinged about, we should still add apparmor=1 because even though lsm=apparmor overrides the security= parameter we should still ask apparmor to activate itself.
