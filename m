From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uv-build: init at 0.6.6
Date: Wed, 12 Mar 2025 23:08:02 +0000
Message-ID: <388519.rc1992413136@nixpkgs.nixlore.dev>
In-Reply-To: <388519.rc1992374924@nixpkgs.nixlore.dev>
References: <388519@nixpkgs.nixlore.dev> <388519.rc1992374924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388519#discussion_r1992413136
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uv-build/default.nix b/pkgs/development/python-modules/uv-build/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  buildAndTestSubdir = "crates/uv-build";
> +
> +  # $src/.github/workflows/build-binaries.yml#L139
> +  maturinBuildFlags = [ "--profile=minimal-size" ];
> +
> +  pythonImportsCheck = [ "uv_build" ];
> +

> This is better suited to a passthru, right? Because I need to build a package with `uv_build`?

Yes, this is good!
