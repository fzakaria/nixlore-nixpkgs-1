From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Wed, 13 Nov 2024 18:14:49 +0000
Message-ID: <355716.rc1840954823@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.662685a42111@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.662685a42111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r1840954823
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,290 @@
> [...]
> +        ProtectKernelModules = true;
> +        ProtectHostname = true;
> +        ProtectProc = "invisible";
> +        MemoryDenyWriteExecute = true;
> +        UMask = "0077";
> +        AmbientCapabilities = lib.optionalString (
> +          (cfg.settings.scheme.http_port != (-1) && cfg.settings.scheme.http_port < 1024)
> +          || (cfg.settings.scheme.https_port != (-1) && cfg.settings.scheme.http_port < 1024)

```suggestion
          (cfg.settings.scheme.http_port != -1 && cfg.settings.scheme.http_port < 1024)
          || (cfg.settings.scheme.https_port != -1 && cfg.settings.scheme.http_port < 1024)
```
