From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jre_minimal: fix cross build
Date: Sun, 13 Apr 2025 07:52:21 +0000
Message-ID: <394601.rc2041069221@nixpkgs.nixlore.dev>
In-Reply-To: <394601.patch.3aa9f671e217@nixpkgs.nixlore.dev>
References: <394601@nixpkgs.nixlore.dev> <394601.patch.3aa9f671e217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394601#discussion_r2041069221
X-GitHub-Login: uninsane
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

```suggestion
    jlink = "${buildPackages.jdk}/lib/openjdk/bin/jlink";
```

unless there's a benefit to the wildcards that i'm missing?
