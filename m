From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lubelogger: init
Date: Wed, 19 Nov 2025 05:24:40 +0000
Message-ID: <371458.rc2540586487@nixpkgs.nixlore.dev>
In-Reply-To: <371458.patch.8cbcf5b6699e@nixpkgs.nixlore.dev>
References: <371458@nixpkgs.nixlore.dev> <371458.patch.8cbcf5b6699e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371458#discussion_r2540586487
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
> @@ -0,0 +1,134 @@
> [...]
> +      openFirewall = lib.mkOption {
> +        description = "Open ports in the firewall for the LubeLogger web interface.";
> +        default = false;
> +        type = lib.types.bool;
> +      };
> +
> +      settings = lib.mkOption {
> +        type = lib.types.submodule { freeformType = with lib.types; attrsOf str; };

Did you specifically want a submodule for something?

Since we aren't declaring any sub-options or importing any sub-modules, it'd be simpler to do:


```suggestion
        type = with lib.types; attrsOf str;
```
