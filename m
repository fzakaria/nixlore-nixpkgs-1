From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Mon, 09 Dec 2024 19:39:48 +0000
Message-ID: <351933.rc1876606974@nixpkgs.nixlore.dev>
In-Reply-To: <351933.patch.b1b06dcf1492@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.patch.b1b06dcf1492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1876606974
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marytts/package.nix b/pkgs/by-name/ma/marytts/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  # Gradle 8 complains about implicit task dependencies when using `installDist`.
> +  # See https://github.com/marytts/marytts/issues/1112
> +  gradle_7,
> +  makeWrapper,
> +  jdk,
> +  nixosTests,
> +}:
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```

Nitpick: `gcc` or another C compiler is not needed here, so use `stdenvNoCC` to avoid pulling one in when building this package.
