From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Fri, 22 Mar 2024 21:31:27 +0000
Message-ID: <291640.rc1536244111@nixpkgs.nixlore.dev>
In-Reply-To: <291640.patch.5d7d3dcfe782@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev> <291640.patch.5d7d3dcfe782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#discussion_r1536244111
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -54,7 +54,7 @@ in
>          Type = "simple";
>          User = cfg.user;
>          Group = cfg.group;
> -        ExecStart = "${cfg.package}/bin/NzbDrone -nobrowser -data='${cfg.dataDir}'";
> +        ExecStart = "${lib.getExe cfg.package} -nobrowser -data=${lib.escapeShellArg cfg.dataDir}";

I think the _technically correct_ way to do this is `utils.escapeSystemdExecArgs` (`utils` being a NixOS `specialArg`, like `lib`, `config`, or `pkgs`)
