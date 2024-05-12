From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: use full path in EDITOR environment variable
Date: Sun, 12 May 2024 04:41:12 +0000
Message-ID: <310982.rc1597549868@nixpkgs.nixlore.dev>
In-Reply-To: <310982.patch.e12bc56dd692@nixpkgs.nixlore.dev>
References: <310982@nixpkgs.nixlore.dev> <310982.patch.e12bc56dd692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310982#discussion_r1597549868
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
> @@ -151,7 +151,7 @@ in
>      environment.systemPackages = [
>        cfg.finalPackage
>      ];
> -    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "nvim");
> +    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "${cfg.finalPackage}/bin/nvim");

```diff
-"${cfg.finalPackage}/bin/nvim"
+(lib.getExe cfg.finalPackage)
```
