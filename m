From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Sun, 21 Apr 2024 21:13:01 +0000
Message-ID: <305132.rc1573919231@nixpkgs.nixlore.dev>
In-Reply-To: <305132.patch.d58b11c1e0ae@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.patch.d58b11c1e0ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1573919231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
> @@ -0,0 +1,261 @@
> [...]
> +    ++ enabled
> +  );
> +
> +  filesenderConfigPhpFile = format.generate "config.php" cfg.settings;
> +
> +  filesenderConfigDirectory = pkgs.stdenv.mkDerivation {
> +    name = "filesender-config";
> +    phases = [ "buildtree" ];

Then we also don't need to overwrite phases here which should almost never be done.
