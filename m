From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4.1.1
Date: Wed, 23 Apr 2025 10:05:49 +0000
Message-ID: <400606.c2823775516@nixpkgs.nixlore.dev>
In-Reply-To: <400606@nixpkgs.nixlore.dev>
References: <400606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400606#issuecomment-2823775516
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's a diff fixing the issue and remove the extra dependency to ruby which seems to be not needed.
> 
> ```diff
> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> index ad8654503d..094ecfc2ab 100644
> --- a/pkgs/by-name/gz/gz-cmake/package.nix
> +++ b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -4,21 +4,21 @@
>    fetchFromGitHub,
>    cmake,
>    pkg-config,
> -  ruby,
>    doxygen,
>    graphviz,
>  }:
>  let
> -  version = "4.1.1";
> -  tag_version = "${lib.versions.major version}_${version}";
> +  tag = "gz-cmake4_4.1.1";
> +  version = lib.head (lib.tail (lib.splitString "_" tag));
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "gz-cmake";
>    version = version;
> +
>    src = fetchFromGitHub {
>      owner = "gazebosim";
>      repo = "gz-cmake";
> -    tag = "gz-cmake${tag_version}";
> +    inherit tag;
>      hash = "sha256-BWgRm+3UW65Cu7TqXtFFG05JlYF52dbpAsIE8aDnJM0=";
>    };
>  
> @@ -29,10 +29,6 @@
>      graphviz
>    ];
>  
> -  buildInputs = [
> -    ruby
> -  ];
> -
>    cmakeFlags = [
>      "-DBUILD_TESTING=OFF"
>    ];
> @@ -40,7 +36,7 @@
>    meta = {
>      description = "CMake modules to build Gazebo projects";
>      homepage = "https://github.com/gazebosim/gz-cmake";
> -    changelog = "https://github.com/gazebosim/gz-cmake/releases/tag/gz-cmake${tag_version}";
> +    changelog = "https://github.com/gazebosim/gz-cmake/releases/tag/${tag}";
>      license = lib.licenses.asl20;
>      platforms = lib.platforms.unix;
>      maintainers = with lib.maintainers; [ guelakais ];
> ```

done
