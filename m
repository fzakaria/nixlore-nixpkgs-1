From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Filebrowser service
Date: Sun, 02 Jun 2024 15:33:13 +0000
Message-ID: <306615.rc1623486883@nixpkgs.nixlore.dev>
In-Reply-To: <306615.patch.1bb59ab0e1d4@nixpkgs.nixlore.dev>
References: <306615@nixpkgs.nixlore.dev> <306615.patch.1bb59ab0e1d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306615#discussion_r1623486883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/filebrowser.nix b/nixos/modules/services/misc/filebrowser.nix
> @@ -0,0 +1,152 @@
> [...]
> +    };
> +  };
> +
> +  config = let
> +    cfg = config.services.filebrowser;
> +
> +    cmd =
> +      "${cfg.package}/bin/filebrowser --config='${cfg.dataDir}/config.json' --database='${cfg.dataDir}/database.boltdb'";

```suggestion
      "${lib.getExe cfg.package} --config='${cfg.dataDir}/config.json' --database='${cfg.dataDir}/database.boltdb'";
```
