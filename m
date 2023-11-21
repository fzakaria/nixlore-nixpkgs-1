From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 21 Nov 2023 22:13:22 +0000
Message-ID: <268378.rc1401273774@nixpkgs.nixlore.dev>
In-Reply-To: <268378.patch.df48d10e6694@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.patch.df48d10e6694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1401273774
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/comfyui.nix b/nixos/modules/services/web-apps/comfyui.nix
> @@ -0,0 +1,140 @@
> [...]
> +        defaultText = "pkgs.comfyui";
> +        description = mdDoc "ComfyUI base package to use";
> +      };
> +
> +      torchPackage = mkOption {
> +        type = types.package;
> +        default = pkgs.python311.pkgs.torch;
> +        defaultText = "pkgs.python311.pkgs.torch";

```suggestion
        default = pkgs.python3Packages.torch;
        defaultText = literalExpression "pkgs.python3Packages.torch";
        example = literalExpression "pkgs.python3Packages.torchWithRocm";
```
