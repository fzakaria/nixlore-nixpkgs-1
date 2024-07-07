From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypilot: init at 0.6.0
Date: Sun, 07 Jul 2024 23:53:52 +0000
Message-ID: <324602.rc1667794923@nixpkgs.nixlore.dev>
In-Reply-To: <324602.patch.b9bc4a9d299c@nixpkgs.nixlore.dev>
References: <324602@nixpkgs.nixlore.dev> <324602.patch.b9bc4a9d299c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324602#discussion_r1667794923
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skypilot/package.nix b/pkgs/by-name/sk/skypilot/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  lib,
> +  pkgs,
> +  stdenv,
> +  fetchFromGitHub,
> +  python3Packages
> +}:
> +
> +python3Packages.buildPythonPackage rec {

I haven't looked too deeply at the source, but it seems like the package you're building is only used purely as a binary, in which case this should be `buildPythonApplication` instead. If it's the case that you plan on importing the module, then you can keep as is.

See: https://nixos.org/manual/nixpkgs/unstable/#buildpythonapplication-function
