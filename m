From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flaresolverr: init at 3.3.21 + nixos/flaresolverr: initial commit
Date: Wed, 17 Jul 2024 07:31:35 +0000
Message-ID: <324894.rc1680565823@nixpkgs.nixlore.dev>
In-Reply-To: <324894.patch.c9c14f86dbd8@nixpkgs.nixlore.dev>
References: <324894@nixpkgs.nixlore.dev> <324894.patch.c9c14f86dbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324894#discussion_r1680565823
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/flaresolverr.nix b/nixos/modules/services/misc/flaresolverr.nix
> @@ -0,0 +1,58 @@
> [...]
> +        SyslogIdentifier = "flaresolverr";
> +        Restart = "always";
> +        RestartSec = 5;
> +        Type = "simple";
> +        DynamicUser = true;
> +        RuntimeDirectory = "flaresolverr";
> +        WorkingDirectory = "/run/flaresolverr";
> +        ExecStart = "${lib.getExe cfg.package}";

Nit: can just be `ExecStart = lib.getExe cfg.package`, no need for interpolation.
