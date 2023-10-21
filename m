From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Sat, 21 Oct 2023 09:53:44 +0000
Message-ID: <262188.rc1367699200@nixpkgs.nixlore.dev>
In-Reply-To: <262188.patch.68b79079220d@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev> <262188.patch.68b79079220d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#discussion_r1367699200
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/flutter3/set-flutter-gradle-cache.patch b/pkgs/development/compilers/flutter/patches/flutter3/set-flutter-gradle-cache.patch
> @@ -0,0 +1,45 @@
> [...]
> +index 6d1e3e7345..8ef5c630c8 100644
> +--- a/packages/flutter_tools/lib/src/android/gradle.dart
> ++++ b/packages/flutter_tools/lib/src/android/gradle.dart
> +@@ -181,9 +181,11 @@ class AndroidGradleBuilder implements AndroidBuilder {
> +        _usage = usage,
> +        _gradleUtils = gradleUtils,
> +        _androidStudio = androidStudio,
> ++       _flutterProjectCacheDir = platform.environment["FLUTTER_GRADLE_PROJECT_CACHE"] ?? "${platform.environment["HOME"]}/.gradle_android_cache",

I'm not too sold on this default path. Shouldn't we be using an [XDG base directory](https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html) like XDG_CACHE_HOME?
