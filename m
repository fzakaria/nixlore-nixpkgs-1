From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.{idea,pycharm}-community-src: 2024.3.1.1 -> 2025.1.1.1, refactor
Date: Thu, 15 May 2025 04:55:33 +0000
Message-ID: <402057.rc2090246053@nixpkgs.nixlore.dev>
In-Reply-To: <402057.rc2086641016@nixpkgs.nixlore.dev>
References: <402057@nixpkgs.nixlore.dev> <402057.rc2086641016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402057#discussion_r2090246053
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -30,16 +30,27 @@
> [...]
>    mvnDeps,
> +  repositories,
> +  kotlin-jps-plugin,
> +  kotlinc,
>  }:
>  
>  let
> -  kotlin_2_0_21 = kotlin.overrideAttrs (oldAttrs: {

@theCapypara it's actually because we're changing the pinned Kotlin version source to be inside the IDEA source.

In IDEA source the `.idea/kotlinc.xml` file specified a Kotlin version that would always properly build the IDEA source, thus minimized the conflicts that can arise from different Kotlin versions.

Modifing `unpackPhase` is required because the source is also changed to use the JetBrains cache redirector (like in standard build process) for the ease of prefetching, but it returns a JAR file which `stdenv` doesn't know how to unpack.
