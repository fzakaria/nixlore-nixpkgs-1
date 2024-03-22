From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Fri, 22 Mar 2024 03:28:34 +0000
Message-ID: <296679.rc1535001993@nixpkgs.nixlore.dev>
In-Reply-To: <296679.rc1533345054@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.rc1533345054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1535001993
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -0,0 +1,114 @@
> [...]
> +        OCIS_CONFIG_DIR = "${cfg.stateDir}/config";
> +        OCIS_BASE_DATA_PATH = "${cfg.stateDir}";
> +      };
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${lib.Exe cfg.package} server";
> +        WorkingDirectory = cfg.stateDir;
> +        DynamicUser = true;

TIL, thanks! Created static and use overridable user+group, and used that in service config
