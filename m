From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eruption: init module at 0.3.5-unstable-2023-12-19
Date: Fri, 18 Jul 2025 12:13:39 +0000
Message-ID: <407887.rc2215901296@nixpkgs.nixlore.dev>
In-Reply-To: <407887.patch.69c9422c9531@nixpkgs.nixlore.dev>
References: <407887@nixpkgs.nixlore.dev> <407887.patch.69c9422c9531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407887#discussion_r2215901296
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/eruption.nix b/nixos/modules/services/hardware/eruption.nix
> @@ -0,0 +1,282 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "eruption" { };
> +
> +    enableExperimentalFeatures = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Set this to true, to enable feature-gated functionality. May expose serious bugs";
> +    };

```suggestion
    enableExperimentalFeatures = lib.mkEnableOption "feature-gated functionality. May expose serious bugs";
```
