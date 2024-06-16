From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: big opengl cleanups
Date: Sun, 16 Jun 2024 11:34:57 +0000
Message-ID: <320228.rc1641798946@nixpkgs.nixlore.dev>
In-Reply-To: <320228.patch.1e3c610b8442@nixpkgs.nixlore.dev>
References: <320228@nixpkgs.nixlore.dev> <320228.patch.1e3c610b8442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320228#discussion_r1641798946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/graphics.nix b/nixos/modules/hardware/graphics.nix
> @@ -0,0 +1,126 @@
> [...]
> +    paths = [ cfg.package32 ] ++ cfg.extraPackages32;
> +  };
> +in
> +{
> +  imports = [
> +    (lib.mkRenamedOptionModule [ "services" "xserver" "vaapiDrivers" ] [ "hardware" "opengl" "extraPackages" ])
> +    (lib.mkRemovedOptionModule [ "hardware" "opengl" "s3tcSupport" ] "S3TC support is now always enabled in Mesa.")
> +    (lib.mkRemovedOptionModule [ "hardware" "opengl" "driSupport"] "The setting can be removed.")

We should probably mention, that this was a no-op in the first place
