From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: add feature bands
Date: Fri, 29 Mar 2024 20:11:54 +0000
Message-ID: <299822.rc1544831297@nixpkgs.nixlore.dev>
In-Reply-To: <299822.patch.3328c8b30f90@nixpkgs.nixlore.dev>
References: <299822@nixpkgs.nixlore.dev> <299822.patch.3328c8b30f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299822#discussion_r1544831297
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -390,17 +388,33 @@ Examples:
> [...]
> +    declare -A feature_bands
> +    unset latest_sdk
> +
> +    for sdk_version in "${sdk_versions[@]}"; do
> +      sdk_base_version=${sdk_version%-*}
> +      feature_band=${sdk_base_version:0:-2}xx
> +      # sometimes one release has e.g. both 8.0.202 and 8.0.203
> +      [[ ! ${feature_bands[$feature_band]+true} ]] || continue

Do we have a guarantee here that they're sorted in highest to lowest version? Or do we risk ending up with 8.0.202 in nixpkgs when 8.0.203 was available but placed later on the list of SDK versions?
