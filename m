From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlagent: init at 1.25.0
Date: Sun, 13 Jul 2025 22:23:34 +0000
Message-ID: <424934.rc2203548495@nixpkgs.nixlore.dev>
In-Reply-To: <424934.patch.29a7ca734070@nixpkgs.nixlore.dev>
References: <424934@nixpkgs.nixlore.dev> <424934.patch.29a7ca734070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424934#discussion_r2203548495
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victorialogs.nix b/nixos/modules/services/databases/victorialogs.nix
> @@ -61,15 +74,34 @@ in
> [...]
>        description = "VictoriaLogs logs database";
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
>        startLimitBurst = 5;
>  
>        serviceConfig = {
> -        ExecStart = escapeShellArgs startCLIList;
> +        ExecStart = escapeShellArgs (

This should use utils.escapeSystemdExecArgs
