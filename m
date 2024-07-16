From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Tue, 16 Jul 2024 11:36:11 +0000
Message-ID: <326372.rc1679236784@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1679236784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,263 @@
> [...]
> +            "~@privileged"
> +          ];
> +          SystemCallArchitectures = "native";
> +
> +          UMask = 77;
> +        }
> +        // optionalAttrs (cfg.environmentFile != null) {
> +          EnvironmentFile = builtins.toPath cfg.environmentFile;

```suggestion
          EnvironmentFile = cfg.environmentFile;
```
