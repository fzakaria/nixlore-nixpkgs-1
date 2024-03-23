From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Sat, 23 Mar 2024 06:59:39 +0000
Message-ID: <291640.rc1536580426@nixpkgs.nixlore.dev>
In-Reply-To: <291640.rc1536244111@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev> <291640.rc1536244111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#discussion_r1536580426
X-GitHub-Login: tie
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

Oh, thank you, I didn’t known this function exists!
```
$ cd nixpkgs/nixos
$ rg -l escapeShellArgs | wc -l
123
$ rg -l escapeSystemdExecArg | wc -l
22
```
Doesn’t seem like it’s used in nixpkgs as much as it should be, unfortunately.
