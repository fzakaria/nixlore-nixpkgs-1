From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sat, 01 Mar 2025 03:34:34 +0000
Message-ID: <381224.rc1976260399@nixpkgs.nixlore.dev>
In-Reply-To: <381224.patch.256b5aa9b0e5@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev> <381224.patch.256b5aa9b0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1976260399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-appliance-debian/package.nix b/pkgs/by-name/li/libguestfs-appliance-debian/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    name = "debian-testing-${debianArch}";
> +    fullName = "Debian testing (${debianArch})";
> +    debs =
> +      {
> +        amd64 = import ./deb-closure-amd64.nix { inherit fetchurl; };
> +        arm64 = import ./deb-closure-arm64.nix { inherit fetchurl; };
> +      }
> +      .${debianArch};

This requires an or with a throw otherwise we get a syntax error on other arches
