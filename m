From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dolibarr: pin php version (to 8.3)
Date: Sat, 29 Mar 2025 10:40:59 +0000
Message-ID: <394153.rc2019771971@nixpkgs.nixlore.dev>
In-Reply-To: <394153.patch.605ed28375ef@nixpkgs.nixlore.dev>
References: <394153@nixpkgs.nixlore.dev> <394153.patch.605ed28375ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394153#discussion_r2019771971
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
> @@ -341,7 +341,7 @@ in
>  
>          script = ''
>            # extract the 'main instance unique id' secret that the dolibarr installer generated for us, store it in a file for use by our own NixOS generated configuration file
> -          ${pkgs.php}/bin/php -r "include '${cfg.stateDir}/conf.php'; file_put_contents('${cfg.stateDir}/dolibarr_main_instance_unique_id', \$dolibarr_main_instance_unique_id);"
> +          ${lib.getExe cfg.phpPackage} -r "include '${cfg.stateDir}/conf.php'; file_put_contents('${cfg.stateDir}/dolibarr_main_instance_unique_id', \$dolibarr_main_instance_unique_id);"

I don't see `phpPackage` inside `cfg`, but only inside `services.phpfpm.pools.dolibarr`. Am I missing something?
