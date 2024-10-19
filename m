From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corefreq: init at 1.98.4
Date: Sat, 19 Oct 2024 15:47:27 +0000
Message-ID: <330049.rc1807390795@nixpkgs.nixlore.dev>
In-Reply-To: <330049.patch.dcc8b99d856d@nixpkgs.nixlore.dev>
References: <330049@nixpkgs.nixlore.dev> <330049.patch.dcc8b99d856d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330049#discussion_r1807390795
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/corefreq.nix b/nixos/modules/programs/corefreq.nix
> @@ -0,0 +1,50 @@
> [...]
> +    boot.extraModulePackages = [ cfg.package ];
> +
> +    # Create a systemd service for the corefreq daemon
> +    systemd.services.corefreq = {
> +      description = "CoreFreq daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStartPre = "${lib.getExe' cfg.kmod "modprobe"} corefreqk";

Shouldn't this instead use `boot.kernelModules` and `boot.extraModulePackages`?
