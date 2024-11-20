From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Wed, 20 Nov 2024 19:00:16 +0000
Message-ID: <352300.rc1850835967@nixpkgs.nixlore.dev>
In-Reply-To: <352300.patch.3e710e6d15bd@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.patch.3e710e6d15bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1850835967
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
> @@ -0,0 +1,110 @@
> [...]
> +      unitConfig.ConditionPathIsDirectory = "/sys/kernel/sched_ext";
> +
> +      startLimitIntervalSec = 30;
> +      startLimitBurst = 2;
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${lib.getExe' cfg.package cfg.scheduler} ${lib.concatStringsSep " " cfg.extraArgs}";

Should use `utils.escapeSystemdExecArgs`
