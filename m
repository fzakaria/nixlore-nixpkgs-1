From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sun, 08 Feb 2026 22:01:50 +0000
Message-ID: <391574.rc2779924615@nixpkgs.nixlore.dev>
In-Reply-To: <391574.patch.0b68ffcf72d7@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev> <391574.patch.0b68ffcf72d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2779924615
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -16,8 +16,7 @@ let
>      ;
>  
>    cfg = config.services.kmscon;
> -
> -  autologinArg = lib.optionalString (cfg.autologinUser != null) "-f ${cfg.autologinUser}";
> +  gettyCmd = config.services.getty.kmscon;

```suggestion
  gettyCmd = config.services.getty.kmsconGettyArgs;
```
