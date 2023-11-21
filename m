From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 21 Nov 2023 22:11:57 +0000
Message-ID: <268378.rc1401272710@nixpkgs.nixlore.dev>
In-Reply-To: <268378.patch.df48d10e6694@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.patch.df48d10e6694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1401272710
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/comfyui.nix b/nixos/modules/services/web-apps/comfyui.nix
> @@ -0,0 +1,140 @@
> [...]
> +        default = "/var/lib/comfyui";
> +        description = mdDoc "path to the folders which stores models, custom nodes, input and output files";
> +      };
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.comfyui;
> +        defaultText = "pkgs.comfyui";

```suggestion
        defaultText = literalExpression "pkgs.comfyui";
        example = literalExpression "pkgs.comfyui-rocm";
```
