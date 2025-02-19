From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flashprog: Install udev rules and introduce module
Date: Wed, 19 Feb 2025 17:05:30 +0000
Message-ID: <382965.rc1962062677@nixpkgs.nixlore.dev>
In-Reply-To: <382965.rc1958853253@nixpkgs.nixlore.dev>
References: <382965@nixpkgs.nixlore.dev> <382965.rc1958853253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382965#discussion_r1962062677
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/flashprog.nix b/nixos/modules/programs/flashprog.nix
> @@ -0,0 +1,28 @@
> [...]
> +        used by flashprog.
> +      '';
> +    };
> +    package = lib.mkPackageOption pkgs "flashprog" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.udev.packages = [ cfg.package ];

I think the proper way to do this is with dedicated NixOS modules. I will leave this as for now and update it later.
