From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj-data: init at 1.16.0
Date: Thu, 18 Jan 2024 09:36:23 +0000
Message-ID: <280062.rc1457173109@nixpkgs.nixlore.dev>
In-Reply-To: <280062.rc1449449636@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev> <280062.rc1449449636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062#discussion_r1457173109
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proj-data/package.nix b/pkgs/by-name/pr/proj-data/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests =
> +    let
> +      # build custom package containing `nz_linz` grids
> +      projDataWithGrid = finalAttrs.finalPackage.overrideAttrs (_: {
> +        postInstall = "cp nz_linz/* $out/";

Yes, I would like to, but `finalPackage` doesn't support `override` (it supports only `overrideAttrs`). Any suggestions are welcome.
