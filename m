From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: automatically import system certificates
Date: Sun, 11 May 2025 13:28:30 +0000
Message-ID: <405873.rc2083524909@nixpkgs.nixlore.dev>
In-Reply-To: <405873.rc2083214337@nixpkgs.nixlore.dev>
References: <405873@nixpkgs.nixlore.dev> <405873.rc2083214337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405873#discussion_r2083524909
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1205,6 +1205,8 @@ in
>  
>                ${lib.getExe occ} upgrade
>  
> +              ${lib.getExe occ} security:certificates:import /etc/ssl/certs/ca-certificates.crt

Thinking more about this, the least intrusive and most useful way to fix this would be adding a new config.php option to specify the base certificate bundle. Then we can easily set it in the module without patching the package.
