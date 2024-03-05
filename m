From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add package tests
Date: Tue, 05 Mar 2024 21:19:55 +0000
Message-ID: <277530.rc1513513870@nixpkgs.nixlore.dev>
In-Reply-To: <277530.patch.55a283228c07@nixpkgs.nixlore.dev>
References: <277530@nixpkgs.nixlore.dev> <277530.patch.55a283228c07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277530#discussion_r1513513870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -99,6 +108,22 @@ rec {
>          echo ${ncurses6} >> $out/nix-support/manual-runtime-dependencies
>        '';
>  
> +      passthru.tests = {

fails on darwin

```
FAILURE: Build failed with an exception.
* What went wrong:
Gradle could not start your build.
> Could not initialize native services.
   > Failed to load native library 'libnative-platform.dylib' for Mac OS X x86_64.
* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.
gradle --version returned a non-zero exit code.
FAILURE: Build failed with an exception.
* What went wrong:
Gradle could not start your build.
> Could not initialize native services.
   > Failed to load native library 'libnative-platform.dylib' for Mac OS X x86_64.
* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.
error: builder for '/nix/store/pdfs37wfivmii12mqmx95xp6vlzn53qz-actual.drv' failed with exit code 1;
```
