From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: add feature bands
Date: Fri, 29 Mar 2024 20:18:51 +0000
Message-ID: <299822.rc1544837074@nixpkgs.nixlore.dev>
In-Reply-To: <299822.rc1544831297@nixpkgs.nixlore.dev>
References: <299822@nixpkgs.nixlore.dev> <299822.rc1544831297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299822#discussion_r1544837074
X-GitHub-Login: corngood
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

Yeah, it sorts them descending and then takes the first one for each feature level.

I'm not sure why both of those sdks are included in the 2.0.3 'release'.
