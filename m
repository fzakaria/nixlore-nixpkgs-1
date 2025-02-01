From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.uv-dynamic-versioning: init at 0.4.0
Date: Sat, 01 Feb 2025 19:55:49 +0000
Message-ID: <378054.rc1938335563@nixpkgs.nixlore.dev>
In-Reply-To: <378054.rc1938322779@nixpkgs.nixlore.dev>
References: <378054@nixpkgs.nixlore.dev> <378054.rc1938322779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378054#discussion_r1938335563
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    hash = "sha256-5pc05yazeHyQvmNk0uy6XkLrmX4ZQF6Lj7fDDtVcpu4=";
> +  };
> +
> +  build-system = [
> +    hatchling
> +  ];
> +
> +  pythonRemoveDeps = [ "uv_dynamic_versioning" ];

Oh yes ! This is not needed anymore. Until recently, this package was relying on itself.
We reported this upstream, and it has now been removed.
See https://github.com/ninoseki/uv-dynamic-versioning/issues/10

I removed this forgotten line.
