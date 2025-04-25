From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Fri, 25 Apr 2025 12:38:58 +0000
Message-ID: <376176.rc2060166025@nixpkgs.nixlore.dev>
In-Reply-To: <376176.rc1995838880@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev> <376176.rc1995838880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#discussion_r2060166025
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist-core.nix b/nixos/modules/services/web-apps/grist-core.nix
> @@ -0,0 +1,250 @@
> [...]
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +          RemoveIPC = true;
> +          PrivateMounts = true;
> +
> +          EnvironmentFile = cfg.environmentFiles;
> +        }
> +        // (lib.optionalAttrs cfg.enableSandboxing {

It was an attempt to circumvent the issue I've described here: https://github.com/NixOS/nixpkgs/pull/376176#issuecomment-2830312715

By sandboxing I could overwrite `/usr/bin/python3` with the python environment from the nix store
