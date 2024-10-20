From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corefreq: init at 1.98.4
Date: Sun, 20 Oct 2024 01:31:24 +0000
Message-ID: <330049.rc1807555328@nixpkgs.nixlore.dev>
In-Reply-To: <330049.rc1807390795@nixpkgs.nixlore.dev>
References: <330049@nixpkgs.nixlore.dev> <330049.rc1807390795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330049#discussion_r1807555328
X-GitHub-Login: mrene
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

Good point. Maybe I was thinking that the service would load it on demand, but the service is set to always start. I moved it to boot.kernelModules and removed the call to modprobe.
