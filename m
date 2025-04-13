From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jre_minimal: fix cross build
Date: Sun, 13 Apr 2025 09:14:35 +0000
Message-ID: <394601.rc2041082143@nixpkgs.nixlore.dev>
In-Reply-To: <394601.rc2041069221@nixpkgs.nixlore.dev>
References: <394601@nixpkgs.nixlore.dev> <394601.rc2041069221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394601#discussion_r2041082143
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6086,11 +6086,15 @@ with pkgs;
> [...]
> +    jlink = "${buildPackages.jdk17}/lib/*/bin/jlink";
>    };
>    jre21_minimal = callPackage ../development/compilers/openjdk/jre.nix {
>      jdk = jdk21;
> +    jlink = "${buildPackages.jdk21}/lib/*/bin/jlink";
> +  };
> +  jre_minimal = callPackage ../development/compilers/openjdk/jre.nix {
> +    jlink = "${buildPackages.jdk}/lib/*/bin/jlink";

I think I added that to handle different JDK vendors, but I will check again.
