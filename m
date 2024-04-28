From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] argc: support cross-compilation
Date: Sun, 28 Apr 2024 21:19:43 +0000
Message-ID: <305729.rc1582395952@nixpkgs.nixlore.dev>
In-Reply-To: <305729.rc1582071121@nixpkgs.nixlore.dev>
References: <305729@nixpkgs.nixlore.dev> <305729.rc1582071121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305729#discussion_r1582395952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    tests = {
> +      cross = (nixpkgsFun {
> +        localSystem = stdenv.buildPlatform;
> +        crossSystem =
> +          (if stdenv.buildPlatform.isAarch64 then "x86_64" else "aarch64")
> +          + "-"
> +          + stdenv.buildPlatform.parsed.kernel.name;
> +      }).argc;

``pkgsCross.gnu64`` should be able to do that.

Also we can omit the x86_64 condition. On the correct platforms this is a noop.
