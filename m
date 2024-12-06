From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin: 2.0.0 -> 2.0.21, jetbrains.idea-community-src: 2024.1 -> 2024.3.1, jetbrains.pycharm-community-src: 2024.1 -> 2024.3
Date: Fri, 06 Dec 2024 12:44:07 +0000
Message-ID: <360031.rc1873277382@nixpkgs.nixlore.dev>
In-Reply-To: <360031.patch.931f75bf1d13@nixpkgs.nixlore.dev>
References: <360031@nixpkgs.nixlore.dev> <360031.patch.931f75bf1d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360031#discussion_r1873277382
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -209,27 +222,36 @@ stdenvNoCC.mkDerivation rec {
> [...]
> -      -e 's|MAVEN_PATH_HERE|${maven}/maven|' \
> -      -i build/deps/src/org/jetbrains/intellij/build/impl/BundledMavenDownloader.kt
> +    substituteInPlace \
> +      platform/build-scripts/src/org/jetbrains/intellij/build/kotlin/KotlinCompilerDependencyDownloader.kt \
> +      --replace-fail 'JPS_PLUGIN_CLASSPATH_HERE' '${kotlin-jps-plugin-classpath}'
> +    substituteInPlace \
> +      platform/build-scripts/src/org/jetbrains/intellij/build/kotlin/KotlinCompilerDependencyDownloader.kt \
> +      --replace-fail 'KOTLIN_PATH_HERE' '${kotlin}'

Note: if you have multiple substitutions for a single file, these can be chained on a single `substitute` call:

```suggestion
    substituteInPlace \
      platform/build-scripts/src/org/jetbrains/intellij/build/kotlin/KotlinCompilerDependencyDownloader.kt \
      --replace-fail 'JPS_PLUGIN_CLASSPATH_HERE' '${kotlin-jps-plugin-classpath}' \
      --replace-fail 'KOTLIN_PATH_HERE' '${kotlin}'
```
