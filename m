From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Sat, 19 Oct 2024 08:21:44 +0000
Message-ID: <341963.rc1807243622@nixpkgs.nixlore.dev>
In-Reply-To: <341963.patch.ab7e027b6ef1@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.patch.ab7e027b6ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1807243622
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,41 @@
> [...]
> +      description = "linkding";
> +
> +      environment = {
> +        LD_HOST_DATA_DIR = config.services.linkding.dataDir;
> +        LD_HOST_PORT = builtins.toString config.services.linkding.port;
> +      };
> +
> +      serviceConfig.ExecStart = "${config.services.linkding.package}/bin/linkding";

use `lib.getExe config.services.linkding.package`
