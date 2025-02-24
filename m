From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Mon, 24 Feb 2025 07:11:39 +0000
Message-ID: <362637.rc1967121075@nixpkgs.nixlore.dev>
In-Reply-To: <362637.rc1966955474@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev> <362637.rc1966955474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#discussion_r1967121075
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -94,30 +119,30 @@ stdenv.mkDerivation rec {
> [...]
> +      (lib.cmakeFeature "RSTUDIO_TARGET" (if server then "Server" else "Electron"))
>        (lib.cmakeBool "RSTUDIO_USE_SYSTEM_SOCI" true)
>        (lib.cmakeBool "RSTUDIO_USE_SYSTEM_BOOST" true)
>        (lib.cmakeBool "RSTUDIO_USE_SYSTEM_YAML_CPP" true)
>        (lib.cmakeBool "RSTUDIO_DISABLE_CHECK_FOR_UPDATES" true)
>        (lib.cmakeBool "QUARTO_ENABLED" true)
> -      (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/lib/rstudio")
> +      (lib.cmakeBool "RSTUDIO_CRASHPAD_ENABLED" false) # need to explicitly disable for x86_64-darwin

This should option should be disabled on all platforms.
The comment is there because the cmake variable is only ON by default on x86_64-darwin.
I'll re-check it once I get to a computer, but that's what I remember.
