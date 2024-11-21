From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Thu, 21 Nov 2024 01:22:35 +0000
Message-ID: <352300.rc1851188399@nixpkgs.nixlore.dev>
In-Reply-To: <352300.patch.3e710e6d15bd@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.patch.3e710e6d15bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1851188399
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
> @@ -0,0 +1,110 @@
> [...]
> +      startLimitIntervalSec = 30;
> +      startLimitBurst = 2;
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${lib.getExe' cfg.package cfg.scheduler} ${lib.concatStringsSep " " cfg.extraArgs}";
> +        Restart = "on-failure";
> +        StandardError = "journal";

This is already the default value according [systemd.exec(5)](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#StandardOutput=).
