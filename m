From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add toolchain paths to gradle.properties
Date: Sat, 08 Feb 2025 07:05:09 +0000
Message-ID: <366929.rc1947499292@nixpkgs.nixlore.dev>
In-Reply-To: <366929.patch.709349f6f350@nixpkgs.nixlore.dev>
References: <366929@nixpkgs.nixlore.dev> <366929.patch.709349f6f350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366929#discussion_r1947499292
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -90,11 +90,14 @@ rec {
> [...]
>          let
> +          # set toolchains via environment properties in wrapper and in gradle.properties.
> +          # See https://docs.gradle.org/current/userguide/toolchains.html#sec:custom_loc
>            toolchain = rec {
>              prefix = x: "JAVA_TOOLCHAIN_NIX_${toString x}";
>              varDefs = (lib.imap0 (i: x: "${prefix i} ${x}") javaToolchains);
>              varNames = lib.imap0 (i: x: prefix i) javaToolchains;
>              property = " -Porg.gradle.java.installations.fromEnv='${concatStringsSep "," varNames}'";

Why are we keeping toolchains from env? Can't we drop this way of configuring toolchains now?
