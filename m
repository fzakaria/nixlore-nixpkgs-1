From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build flutter app with flutter 3.19 new Gradle structure
Date: Sun, 24 Mar 2024 10:14:09 +0000
Message-ID: <289936.c2016760311@nixpkgs.nixlore.dev>
In-Reply-To: <289936@nixpkgs.nixlore.dev>
References: <289936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2016760311
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After a lot of trial and error with gradle, I managed to find a solution. Can anybody test this patch to nixpkgs? @hatch01
> 
> ```diff
> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> index 03c2968f4ab9..627a40dcb1db 100644
> --- a/pkgs/development/compilers/flutter/flutter.nix
> +++ b/pkgs/development/compilers/flutter/flutter.nix
> @@ -82,6 +82,9 @@ let
>            "dartSdkVersion": "${dart.version}"
>          }
>          EOF
> +
> +        # Suppress error now that `.gradle` location changed from our patch.
> +        mkdir -p "$out/packages/flutter_tools/gradle/.gradle"
>        '';
>  
>        installPhase = ''
> diff --git a/pkgs/development/compilers/flutter/versions/3_19/patches/gradle-tools-wrapper.patch b/pkgs/development/compilers/flutter/versions/3_19/patches/gradle-tools-wrapper.patch
> new file mode 100644
> index 000000000000..e3943fb394df
> --- /dev/null
> +++ b/pkgs/development/compilers/flutter/versions/3_19/patches/gradle-tools-wrapper.patch
> @@ -0,0 +1,28 @@
> +Adds an intermediate gradle build to change flutter_tools' gradle project from
> +creating `build` and `.gradle` directories in the nix store.
> +This patch moves them to "$HOME/.cache/flutter/nix-flutter-tools-gradle/$engineShortRev"
> +diff --git a/packages/flutter_tools/gradle/settings.gradle b/packages/flutter_tools/gradle/settings.gradle
> +new file mode 100644
> +index 0000000000..b2485c94b4
> +--- /dev/null
> ++++ b/packages/flutter_tools/gradle/settings.gradle
> +@@ -0,0 +1,19 @@
> ++rootProject.buildFileName = "/dev/null"
> ++
> ++def engineShortRev = (new File("$settingsDir/../../../bin/internal/engine.version")).text.take(10)
> ++def dir = new File("$System.env.HOME/.cache/flutter/nix-flutter-tools-gradle/$engineShortRev")
> ++dir.mkdirs()
> ++def file = new File(dir, "settings.gradle")
> ++
> ++file.text = """
> ++rootProject.projectDir = new File("$settingsDir")
> ++apply from: new File("$settingsDir/settings.gradle.kts")
> ++
> ++gradle.allprojects { project ->
> ++  project.beforeEvaluate {
> ++    project.layout.buildDirectory = new File("$dir/build")
> ++  }
> ++}
> ++"""
> ++
> ++includeBuild(dir)
> ```

This works perfectly using my personal flake!
Thank you very much!
