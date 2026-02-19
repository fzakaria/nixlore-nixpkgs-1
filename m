From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.nextflow: init
Date: Thu, 19 Feb 2026 05:21:52 +0000
Message-ID: <402358.rc2825737048@nixpkgs.nixlore.dev>
In-Reply-To: <402358.rc2825490946@nixpkgs.nixlore.dev>
References: <402358@nixpkgs.nixlore.dev> <402358.rc2825490946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402358#discussion_r2825737048
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nextflow.nix b/nixos/modules/programs/nextflow.nix
> @@ -0,0 +1,28 @@
> [...]
> +    package = lib.mkPackageOption pkgs "nextflow" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [
> +      cfg.package
> +    ];
> +    services.envfs.enable = true;

Yeah, good idea. I didn't know this is possible.
