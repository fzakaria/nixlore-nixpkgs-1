From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add settingsFile option
Date: Fri, 24 May 2024 07:11:20 +0000
Message-ID: <314173.rc1612968417@nixpkgs.nixlore.dev>
In-Reply-To: <314173.patch.7826b9f24ece@nixpkgs.nixlore.dev>
References: <314173@nixpkgs.nixlore.dev> <314173.patch.7826b9f24ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314173#discussion_r1612968417
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -186,7 +193,7 @@ in
>            WorkingDirectory = cfg.dataDir;
>            User = cfg.user;
>            Group = cfg.group;
> -          EnvironmentFile = [ environmentFile ];
> +          EnvironmentFile = [ cfg.settingsFile ];

> This option may be specified more than once in which case all specified files are read.
[source](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#EnvironmentFile=:~:text=This%20option%20may%20be%20specified%20more%20than%20once%20in%20which%20case%20all%20specified%20files%20are%20read.)
```suggestion
          EnvironmentFile = [
            environmentFile
            cfg.settingsFile
          ];

```
