From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: add option enableTearFree
Date: Mon, 20 May 2024 13:28:02 +0000
Message-ID: <313105.rc1606781744@nixpkgs.nixlore.dev>
In-Reply-To: <313105.patch.51f847654a10@nixpkgs.nixlore.dev>
References: <313105@nixpkgs.nixlore.dev> <313105.patch.51f847654a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313105#discussion_r1606781744
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -812,6 +818,7 @@ in
>            Section "Device"
>              Identifier "Device-${driver.name}[0]"
>              Driver "${driver.driverName or driver.name}"
> +          ${indent (if cfg.enableTearFree then ''Option "TearFree" "true"'' else "")}

```suggestion
          ${indent (optionalString cfg.enableTearFree ''Option "TearFree" "true"'')}
```
