From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Fri, 12 Jan 2024 09:09:11 +0000
Message-ID: <275947.rc1450096759@nixpkgs.nixlore.dev>
In-Reply-To: <275947.rc1450076381@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev> <275947.rc1450076381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#discussion_r1450096759
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -110,6 +110,9 @@ let
>    gccForLibs_solib = getLib gccForLibs
>      + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
>  
> +  # Analogously to cc_solib and gccForLibs_solib
> +  libcxx_solib = "${lib.getLib libcxx}/lib";

Bc it was that way for darwin and i kept it, just moved to a variable
