From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add settingsFile option
Date: Mon, 03 Jun 2024 13:45:32 +0000
Message-ID: <314798.rc1624490859@nixpkgs.nixlore.dev>
In-Reply-To: <314798.patch.3f0bd8ab85bf@nixpkgs.nixlore.dev>
References: <314798@nixpkgs.nixlore.dev> <314798.patch.3f0bd8ab85bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314798#discussion_r1624490859
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -186,7 +196,10 @@ in
>            WorkingDirectory = cfg.dataDir;
>            User = cfg.user;
>            Group = cfg.group;
> -          EnvironmentFile = [ environmentFile ];
> +          EnvironmentFile = [
> +            environmentFile
> +            (lib.optional (cfg.settingsFile != null) cfg.settingsFile)
> +          ];

`lib.optional` returns a list
```suggestion
          EnvironmentFile = [
            environmentFile
          ] ++ lib.optional (cfg.settingsFile != null) cfg.settingsFile;
```
