From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.13.0 -> 0.18.2
Date: Thu, 15 Aug 2024 17:10:00 +0000
Message-ID: <334854.rc1718727615@nixpkgs.nixlore.dev>
In-Reply-To: <334854.patch.ffa38763a06d@nixpkgs.nixlore.dev>
References: <334854@nixpkgs.nixlore.dev> <334854.patch.ffa38763a06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334854#discussion_r1718727615
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -22,28 +22,32 @@
> [...]
>  
> -  cargoHash = "sha256-qvnkOlcjADV4b+JfFAy9yNaZGaf0ZO7hh9HBg5XmPi0=";
> +  cargoBuildFlags = [
> +    "--release"
> +    "--package rerun-cli"
> +    "--no-default-features"
> +    "--features native_viewer"
> +  ];

--release is the default for both build and test, so you don't need to specify it.  We have `cargoBuildNoDefaultFeatures`, `cargoBuildFeatures`, and the cargoCheck- equivalents for the feature stuff.
