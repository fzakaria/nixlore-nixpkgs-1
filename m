From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: fix up dependencies
Date: Fri, 12 Jan 2024 16:43:35 +0000
Message-ID: <280522.rc1450691231@nixpkgs.nixlore.dev>
In-Reply-To: <280522.rc1450583197@nixpkgs.nixlore.dev>
References: <280522@nixpkgs.nixlore.dev> <280522.rc1450583197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280522#discussion_r1450691231
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/unwrapped.nix b/pkgs/tools/package-management/poetry/unwrapped.nix
> @@ -59,8 +59,8 @@ buildPythonPackage rec {
>    ];
>  
>    pythonRelaxDeps = [
> -    # only pinned to avoid dependency on Rust
> -    "jsonschema"
> +    # platformdirs 4.x is backwards compatible; https://github.com/python-poetry/poetry/commit/eb80d10846f7336b0b2a66ce2964e72dffee9a1c

Poetry can break in python-updates, because it is a leaf-package, and we don't pay much attention to those. I have a slight preference for not pulling another FOD for this minor issue, since the hook has that exact use case.
