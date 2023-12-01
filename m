From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: depend on `shutdown.target` if `DefaultDependencies=no` in almost every case
Date: Fri, 01 Dec 2023 06:52:12 +0000
Message-ID: <271326.rc1411681628@nixpkgs.nixlore.dev>
In-Reply-To: <271326.rc1411458671@nixpkgs.nixlore.dev>
References: <271326@nixpkgs.nixlore.dev> <271326.rc1411458671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271326#discussion_r1411681628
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

Only if it makes sense. I don't really know anything about this service. Should it be considered present from the completion of this service? Like, is there a reason to consider it running, or is there a stop procedure when the system shuts down?
