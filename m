From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add toolchain paths to gradle.properties
Date: Mon, 06 Jan 2025 21:26:07 +0000
Message-ID: <366929.rc1904653681@nixpkgs.nixlore.dev>
In-Reply-To: <366929.rc1899433300@nixpkgs.nixlore.dev>
References: <366929@nixpkgs.nixlore.dev> <366929.rc1899433300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366929#discussion_r1904653681
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -100,6 +103,8 @@ rec {
>            makeWrapper ${java}/bin/java $out/bin/gradle \
>              ${varDefs}
>              --add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain${toolchain.property}"
> +
> +          echo "${toolchain.paths}" > $out/lib/gradle/gradle.properties

I've verified that `gradle build` works with `javaToolchains` empty for a project that specifies a trivially available Java toolchain (set to 21, which is what Gradle currently has for itself).
