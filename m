From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] treewide/nixos: remove `with lib;` part 9
Date: Thu, 26 Dec 2024 10:26:02 +0000
Message-ID: <361257.rc1897828724@nixpkgs.nixlore.dev>
In-Reply-To: <361257.patch.6336c2ac18f1@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev> <361257.patch.6336c2ac18f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257#discussion_r1897828724
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
> @@ -1,42 +1,40 @@
> [...]
> +
> +      ifaceArg = lib.concatStringsSep " -N " (map (i: "-i${i}") (lib.splitString " " iface));
> +      driverArg = lib.optionalString (suppl.driver != null) "-D${suppl.driver}";
> +      bridgeArg = lib.optionalString (suppl.bridge!="") "-b${suppl.bridge}";
> +      confFileArg = lib.optionalString (suppl.configFile.path!=null) "-c${suppl.configFile.path}";
> +      extraConfFile = pkgs.writeText "supplicant-extra-conf-${lib.replaceStrings [" "] ["-"] iface}" ''
> +        ${lib.optionalString suppl.userControlled.enable "ctrl_interface=DIR=${suppl.userControlled.socketDir} GROUP=${suppl.userControlled.group}"}
> +        ${lib.optionalString suppl.configFile.writable "update_config=1"}

There's an extra and unused `confFileArg`
