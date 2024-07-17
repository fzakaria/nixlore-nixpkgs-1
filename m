From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Wed, 17 Jul 2024 08:30:06 +0000
Message-ID: <326372.rc1680652765@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1680652765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,257 @@
> [...]
> +      "--pdfengines-engines=${lib.concatStringsSep "," cfg.pdfEngines}"
> +    ]
> +    ++ optional (cfg.enableBasicAuth) "--api-enable-basic-auth"
> +    ++ optional (cfg.chromium.autoStart) "--chromium-auto-start"
> +    ++ optional (cfg.chromium.disableJavascript) "--chromium-disable-javascript"
> +    ++ optional (cfg.chromium.disableRoutes) "--chromium-disable-routes"
> +    ++ optional (cfg.libreoffice.autoStart) "--libreoffice-auto-start"
> +    ++ optional (cfg.libreoffice.disableRoutes) "--libreoffice-disable-routes";

```suggestion
    ++ optional cfg.enableBasicAuth "--api-enable-basic-auth"
    ++ optional cfg.chromium.autoStart "--chromium-auto-start"
    ++ optional cfg.chromium.disableJavascript "--chromium-disable-javascript"
    ++ optional cfg.chromium.disableRoutes "--chromium-disable-routes"
    ++ optional cfg.libreoffice.autoStart "--libreoffice-auto-start"
    ++ optional cfg.libreoffice.disableRoutes "--libreoffice-disable-routes";
```
