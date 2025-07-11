From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidyPackages: modernize and clean up
Date: Fri, 11 Jul 2025 22:00:20 +0000
Message-ID: <424443.rc2201953580@nixpkgs.nixlore.dev>
In-Reply-To: <424443.patch.0c1a3a55ca00@nixpkgs.nixlore.dev>
References: <424443@nixpkgs.nixlore.dev> <424443.patch.0c1a3a55ca00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424443#discussion_r2201953580
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/notify.nix b/pkgs/applications/audio/mopidy/notify.nix
> @@ -6,16 +6,23 @@
> [...]
>    };
>  
> -  propagatedBuildInputs = [
> +  build-system = [
> +    pythonPackages.setuptools
> +  ];
> +
> +  pythonRelaxDeps = [ "pykka" ];

I had to relax a dependency version: the legacy `format = "setuptools"` was more lenient with version constraints.
