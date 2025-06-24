From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Tue, 24 Jun 2025 08:54:26 +0000
Message-ID: <419487.rc2163350633@nixpkgs.nixlore.dev>
In-Reply-To: <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2163350633
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timekpr/package.nix b/pkgs/by-name/ti/timekpr/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +}:
> +let
> +  pythonPackageNames = [
> +    "dbus-python"
> +    "pygobject3"
> +    "psutil"
> +  ];
> +  python = python3.withPackages (ps: map (name: ps.${name}) pythonPackageNames);

This should be done using the `dependencies` packaging attribute. There shouldn't be a need to create a python-with-packages here.
