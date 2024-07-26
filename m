From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corefreq: init at 1.98.4
Date: Fri, 26 Jul 2024 22:48:28 +0000
Message-ID: <330049.rc1693662269@nixpkgs.nixlore.dev>
In-Reply-To: <330049.rc1693468456@nixpkgs.nixlore.dev>
References: <330049@nixpkgs.nixlore.dev> <330049.rc1693468456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330049#discussion_r1693662269
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/corefreq.nix b/nixos/modules/programs/corefreq.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    # Create a systemd service for the corefreq daemon
> +    systemd.services.corefreq = {
> +      description = "CoreFreq daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStartPre = "${cfg.kmod}/bin/modprobe corefreqk";
> +        ExecStart = "${cfg.package}/bin/corefreqd";

Ah good idea. The `mainProgram` defined in the package was wrong too.
