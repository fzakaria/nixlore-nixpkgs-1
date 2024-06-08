From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/amdvlk: init module
Date: Sat, 08 Jun 2024 19:37:57 +0000
Message-ID: <318175.rc1632097168@nixpkgs.nixlore.dev>
In-Reply-To: <318175.rc1632091264@nixpkgs.nixlore.dev>
References: <318175@nixpkgs.nixlore.dev> <318175.rc1632091264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318175#discussion_r1632097168
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdvlk.nix b/nixos/modules/services/hardware/amdvlk.nix
> @@ -0,0 +1,65 @@
> [...]
> +        driSupport = lib.mkDefault true;
> +        extraPackages = [ cfg.package ];
> +      }
> +      (lib.mkIf cfg.support32Bit.enable {
> +        driSupport32Bit = lib.mkDefault true;
> +        extraPackages32 = [ cfg.support32Bit.package ];
> +      })
> +    ];

Done in https://github.com/NixOS/nixpkgs/pull/318175/commits/52e48f6f78cd1c3c5216caac8e58471b2303f213
