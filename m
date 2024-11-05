From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yalc: migrate from nodePackages
Date: Tue, 05 Nov 2024 07:34:31 +0000
Message-ID: <323301.rc1828859844@nixpkgs.nixlore.dev>
In-Reply-To: <323301.rc1827169210@nixpkgs.nixlore.dev>
References: <323301@nixpkgs.nixlore.dev> <323301.rc1827169210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323301#discussion_r1828859844
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yalc/package.nix b/pkgs/by-name/ya/yalc/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  yarnBuildHook,
> +  yarnConfigHook,
> +  yarnInstallHook,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "yalc";
> +  version = "1.0.0-pre.54-unstable-2023-07-04";

Comes from the package.json, but probably a good idea to use 0-unstable so that the unstableGitUpdater script can be used to auto-update it(not that I think it will be, last commit was over a year ago)
