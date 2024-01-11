From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj-data: init at 1.16.0
Date: Thu, 11 Jan 2024 22:04:22 +0000
Message-ID: <280062.rc1449449636@nixpkgs.nixlore.dev>
In-Reply-To: <280062.patch.0b896418c3bb@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev> <280062.patch.0b896418c3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062#discussion_r1449449636
X-GitHub-Login: l0b0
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

Shouldn't this override `gridPackages` instead?
