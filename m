From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Tue, 12 Nov 2024 18:54:36 +0000
Message-ID: <351933.rc1838613177@nixpkgs.nixlore.dev>
In-Reply-To: <351933.rc1838528467@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.rc1838528467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1838613177
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marytts/package.nix b/pkgs/by-name/ma/marytts/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "marytts";
> +  version = "5.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "marytts";
> +    repo = "marytts";
> +    rev = "1c2aaa0751b7cef8ae83216dd78b4c61232b3840";

I mentioned this above in the PR description: 5.2.1 is quite literally impossible to package (you're welcome to try tracking down lost build artifacts if you want to)
> NOTE: The latest stable version, 5.2.1, is unfortunately impossible to package as there exists no prebuilt artifacts of it remaining and some of its dependencies have been pulled from Maven Central. The latest unstable version works just fine though

EDIT: I think I know why now — I somehow didn't change the package version to unstable 🤦🏼‍♀️
