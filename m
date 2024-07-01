From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envision: init at 0-unstable-2024-06-23
Date: Mon, 01 Jul 2024 21:29:29 +0000
Message-ID: <321015.rc1661560263@nixpkgs.nixlore.dev>
In-Reply-To: <321015.patch.454883d85b75@nixpkgs.nixlore.dev>
References: <321015@nixpkgs.nixlore.dev> <321015.patch.454883d85b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321015#discussion_r1661560263
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/envision.nix b/nixos/modules/programs/envision.nix
> @@ -0,0 +1,55 @@
> [...]
> +        enable = true;
> +        userServices = true;
> +      };
> +    };
> +
> +    security.wrappers."envision" = lib.mkIf cfg.highPriority {
> +      setuid = false;
> +      owner = "root";

Are you sure this should be `root` here? Isn't this a GUI application? Why root access?
