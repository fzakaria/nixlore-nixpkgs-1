From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Wed, 29 Nov 2023 16:53:16 +0000
Message-ID: <267983.rc1409597688@nixpkgs.nixlore.dev>
In-Reply-To: <267983.patch.994df434ba29@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.patch.994df434ba29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1409597688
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

I'm curious why `DefaultDependencies=yes` (the default) isn't right for this unit.

From [man 5 systemd.unit](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#DefaultDependencies=)

<dl><dt>DefaultDependencies=</dt><dd>Takes a boolean argument. If yes, (the default), a few default dependencies will implicitly be created for the unit. The actual dependencies created depend on the unit type. For example, for service units, these dependencies ensure that the service is started only after basic system initialization is completed and is properly terminated on system shutdown. See the respective man pages for details. Generally, only services involved with early boot or late shutdown should set this option to no. It is highly recommended to leave this option enabled for the majority of common units. If set to no, this option does not disable all implicit dependencies, just non-essential ones.</dd></dl>
