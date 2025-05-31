From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{karma,pgbouncer}: use cfg.package instead of global pkgs
Date: Sat, 31 May 2025 11:00:54 +0000
Message-ID: <412435.rc2117706155@nixpkgs.nixlore.dev>
In-Reply-To: <412435.patch.8eed004ff59d@nixpkgs.nixlore.dev>
References: <412435@nixpkgs.nixlore.dev> <412435.patch.8eed004ff59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412435#discussion_r2117706155
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/karma.nix b/nixos/modules/services/monitoring/karma.nix
> @@ -117,7 +117,7 @@ in
>          Type = "simple";
>          DynamicUser = true;
>          Restart = "on-failure";
> -        ExecStart = "${pkgs.karma}/bin/karma --config.file ${cfg.configFile} ${lib.concatStringsSep " " cfg.extraOptions}";
> +        ExecStart = "${lib.getExe cfg.package}/bin/karma --config.file ${cfg.configFile} ${lib.concatStringsSep " " cfg.extraOptions}";

lib.getExe should replace the explicit bin path, right? 

```suggestion
        ExecStart = "${lib.getExe cfg.package} --config.file ${cfg.configFile} ${lib.concatStringsSep " " cfg.extraOptions}";
```
