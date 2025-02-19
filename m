From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flashprog: Install udev rules and introduce module
Date: Wed, 19 Feb 2025 17:31:33 +0000
Message-ID: <382965.rc1962100950@nixpkgs.nixlore.dev>
In-Reply-To: <382965.rc1958853253@nixpkgs.nixlore.dev>
References: <382965@nixpkgs.nixlore.dev> <382965.rc1958853253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382965#discussion_r1962100950
X-GitHub-Login: bjornfor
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

To clarify, do you want me to merge this PR as-is now?
