From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.flax: 0.9.0 -> 0.10.1
Date: Tue, 05 Nov 2024 21:49:56 +0000
Message-ID: <353862.rc1830046536@nixpkgs.nixlore.dev>
In-Reply-To: <353862.rc1829611001@nixpkgs.nixlore.dev>
References: <353862@nixpkgs.nixlore.dev> <353862.rc1829611001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353862#discussion_r1830046536
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flaxlib/default.nix b/pkgs/development/python-modules/flaxlib/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "flaxlib";
> +  version = "0.0.1a1";
> +  pyproject = true;
> +
> +  inherit (flax) src;

You are right. Doing this in the update script is a good idea, however I foresee some problem:
It suffers from a circular dependency. To get the new version of `flaxlib`, you need to inspect the content of the new version of `flax`.
This would suggest updating `flax` first. However, `flaxlib` is itself a dependency of `flax`, so we might not be able to successfully update `flax` first... Apart if we accept that it won't build until we also update `flaxlib`...
