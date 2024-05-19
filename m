From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeplane: minor refactor, 1.11.8 -> 1.11.14
Date: Sun, 19 May 2024 17:30:18 +0000
Message-ID: <312940.c2119308043@nixpkgs.nixlore.dev>
In-Reply-To: <312940@nixpkgs.nixlore.dev>
References: <312940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312940#issuecomment-2119308043
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update to 1.11.14, but I was blocked with:
```
❯ nix build .#freeplane -L
freeplane> Running phase: unpackPhase
freeplane> unpacking source archive /nix/store/p2i15dr6mhl383x2flnak56m3lmrcd71-source
freeplane> source root is source
freeplane> Running phase: patchPhase
freeplane> Running phase: updateAutotoolsGnuConfigScriptsPhase
freeplane> Running phase: configurePhase
freeplane> no configure script, doing nothing
freeplane> Running phase: buildPhase
freeplane> Welcome to Gradle 7.6.4!
freeplane> Here are the highlights of this release:
freeplane>  - Added support for Java 19.
freeplane>  - Introduced `--rerun` flag for individual task rerun.
freeplane>  - Improved dependency block for test suites to be strongly typed.
freeplane>  - Added a pluggable system for Java toolchains provisioning.
freeplane> For more details see https://docs.gradle.org/7.6.4/release-notes.html
freeplane> To honour the JVM settings for this build a single-use Daemon process will be forked. See https://docs.gradle.org/7.6.4/userguide/gradle_daemon.html#sec:disabling_the_daemon.
freeplane> > Starting Daemon> IDLEDaemon will be stopped at the end of the build
freeplane> 
freeplane> > IDLE<-------------> 0% INITIALIZING [18ms]<-------------> 0% INITIALIZING [118ms]<-------------> 0% INITIALIZING [218ms]<-------------> 0% INITIALIZING [318ms]<-------------> 0% INITIALIZING [418ms]> Running init scripts<-------------> 0% INITIALIZING [518ms]<-------------> 0% INITIALIZING [618ms]<-------------> 0% INITIALIZING [718ms]> Running init scripts > Compiling initialization script '/nix/store/8b0c777h7z<-------------> 0% INITIALIZING [818ms]<-------------> 0% INITIALIZING [918ms]<-------------> 0% INITIALIZING [1s]> Running init scripts> Evaluating settings > Compiling settings file 'settings.gradle'> Evaluating settings<-------------> 0% CONFIGURING [1s]> Loading projects<-------------> 0% CONFIGURING [2s]> root project> root project > Compiling build file 'build.gradle'> root project> root project > Resolve dependencies of detachedConfiguration1<-------------> 0% CONFIGURING [3s]> root project > Resolve dependencies of detachedConfiguration4> root project > Resolve dependencies of :classpath<-------------> 0% CONFIGURING [4s]
freeplane> FAILURE: Build failed with an exception.
freeplane> * What went wrong:
freeplane> A problem occurred configuring root project 'freeplane_root'.
freeplane> > Could not resolve all files for configuration ':classpath'.
freeplane>    > Could not find okio-3.2.0.jar (com.squareup.okio:okio:3.2.0).
freeplane>      Searched in the following locations:
freeplane>          file:/nix/store/p807lyf0harakc2m8hpgxcvr03ahb1yr-freeplane-deps-1.11.13/com/squareup/okio/okio/3.2.0/okio-3.2.0.jar
freeplane> * Try:
freeplane> > Run with --stacktrace option to get the stack trace.
freeplane> > Run with --info or --debug option to get more log output.
freeplane> > Run with --scan to get full insights.
freeplane> * Get more help at https://help.gradle.org
freeplane> BUILD FAILED in 5s
freeplane> 
freeplane> 
freeplane> <-------------> 0% WAITING> Deleting unused version-specific caches in /build/source/.gradle
error: builder for '/nix/store/jfm493iwf8vldag8yaih2lxjw3p7i6m5-freeplane-1.11.13.drv' failed with exit code 1;
       last 25 log lines:
       > Daemon will be stopped at the end of the build
       > 
       > FAILURE: Build failed with an exception.
       > 
       > * What went wrong:
       > A problem occurred configuring root project 'freeplane_root'.
       > > Could not resolve all files for configuration ':classpath'.
       >    > Could not find okio-3.2.0.jar (com.squareup.okio:okio:3.2.0).
       >      Searched in the following locations:
       >          file:/nix/store/p807lyf0harakc2m8hpgxcvr03ahb1yr-freeplane-deps-1.11.13/com/squareup/okio/okio/3.2.0/okio-3.2.0.jar
       >
       > * Try:
       > > Run with --stacktrace option to get the stack trace.
       > > Run with --info or --debug option to get more log output.
       > > Run with --scan to get full insights.
       >
       > * Get more help at https://help.gradle.org
       >
       > BUILD FAILED in 5s

       For full logs, run 'nix log /nix/store/jfm493iwf8vldag8yaih2lxjw3p7i6m5-freeplane-1.11.13.drv'.
```
