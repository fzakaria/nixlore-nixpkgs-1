From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.nextflow: init
Date: Thu, 19 Feb 2026 03:21:22 +0000
Message-ID: <402358.rc2825490946@nixpkgs.nixlore.dev>
In-Reply-To: <402358.patch.b80ce90c61ce@nixpkgs.nixlore.dev>
References: <402358@nixpkgs.nixlore.dev> <402358.patch.b80ce90c61ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402358#discussion_r2825490946
X-GitHub-Login: mulatta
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

Should we enable `services.envfs` only for nextflow? (may cause global side-effect?)
