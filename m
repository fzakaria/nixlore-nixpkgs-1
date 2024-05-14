From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: improve doc and code about configFile and adaptive
Date: Tue, 14 May 2024 15:38:31 +0000
Message-ID: <309455.rc1600262179@nixpkgs.nixlore.dev>
In-Reply-To: <309455.rc1600239750@nixpkgs.nixlore.dev>
References: <309455@nixpkgs.nixlore.dev> <309455.rc1600239750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309455#discussion_r1600262179
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -50,8 +50,8 @@ in
>              ${optionalString cfg.debug "--loglevel=debug"} \
>              ${optionalString cfg.ignoreCpuidCheck "--ignore-cpuid-check"} \
>              ${optionalString (cfg.configFile != null) "--config-file ${cfg.configFile}"} \
> -            --dbus-enable \
> -            --adaptive
> +            ${optionalString (cfg.configFile == null) "--adaptative"} \

Just find that https://github.com/NixOS/nixpkgs/pull/310819 has been merged to fix the same issue.

If you are willing to implement the improvements I suggested above, then this PR can still be merged.
