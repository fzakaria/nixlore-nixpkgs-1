From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Wed, 29 Nov 2023 17:03:10 +0000
Message-ID: <267983.rc1409610731@nixpkgs.nixlore.dev>
In-Reply-To: <267983.rc1409597688@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.rc1409597688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1409610731
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
> @@ -258,42 +246,60 @@ in
> [...]
> -          PIDFile = "/run/nslcd/nslcd.pid";
> -          AmbientCapabilities = "CAP_SYS_RESOURCE";
> +    systemd.services = mkMerge [
> +      (mkIf (!cfg.daemon.enable) {
> +        ldap-password = {
> +          wantedBy = [ "sysinit.target" ];
> +          before = [ "sysinit.target" ];
> +          unitConfig.DefaultDependencies = false;

I'm also curious why this isn't a `serviceConfig.Type = "oneshot";`. It looks one-shotty to me.
