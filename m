From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: depend on `shutdown.target` if `DefaultDependencies=no` in almost every case
Date: Wed, 27 Dec 2023 06:09:47 +0000
Message-ID: <271326.rc1436771809@nixpkgs.nixlore.dev>
In-Reply-To: <271326.rc1411458671@nixpkgs.nixlore.dev>
References: <271326@nixpkgs.nixlore.dev> <271326.rc1411458671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271326#discussion_r1436771809
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1408,9 +1408,11 @@ in
> [...]
>      systemd.services.domainname = lib.mkIf (cfg.domain != null) {
>        wantedBy = [ "sysinit.target" ];
> -      before = [ "sysinit.target" ];
> +      before = [ "sysinit.target" "shutdown.target" ];
> +      conflicts = [ "shutdown.target" ];
>        unitConfig.DefaultDependencies = false;
>        serviceConfig.ExecStart = ''${pkgs.nettools}/bin/domainname "${cfg.domain}"'';
> +      serviceConfig.Type = "oneshot";

> does it make sense to start it multiple times during a boot cycle? If it doesn't, then it should RemainAfterExit imo.

What? No, that's not what that's for. `RemainAfterExit` is there so that things like `ExecStop` can have meaning for oneshot logic (and also so that dependent units can have `BindsTo` mean something). If we need a way to designate oneshots that shouldn't be started again by `switch-to-configuration`, we should make another custom `X-` thing like `X-NoStartOnSwitch` or something.
