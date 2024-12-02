From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kotlin compiler can't find "class roots" when compiling with `gradle` and `jdk23` via `javaToolchains`
Date: Mon, 02 Dec 2024 02:55:50 +0000
Message-ID: <360954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360954
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

When compiling a simple Kotlin program using the current `nixpkgs` `gradle` and `jdk23` packages, a
`No class roots are found in the JDK path` error occurs. This seems to only happen when using the `override`
capability to add `jdk23` via `javaToolchains`.  The actual problem seems to be that the Kotlin compiler wants an extra `lib/openjdk` appended to the path to the JDK.

## Steps To Reproduce

1. Open a shell with a `gradle` instance configured as: `(gradle.override { javaToolchains = [ jdk23 ]; })`
2. Run `gradle build` on a `build.gradle` that tries to build a Kotlin program using JDK 23 via `javaToolchains` 

**NOTE**: The problem happens on `aarch64-linux` but not on `aarch64-darwin`.

## Expected behavior

The project should compile without error.

## Error output

```
e: No class roots are found in the JDK path: /nix/store/a1k4dqs487q2xnimym388bkqg99agdsl-openjdk-23.0.1+11

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':compileKotlin'.
> A failure occurred while executing org.jetbrains.kotlin.compilerRunner.GradleCompilerRunnerWithWorkers$GradleKotlinCompilerWorkAction
   > Compilation error. See log for more details

```

## Additional context

There is a sample source repo here: https://github.com/msgilligan/nix-gradle-javatoolchain-kotlin-no-class-roots
It contains everything necessary to reproduce the problem and a `flake.lock` file that should capture a snapshot
of the failing versions.

The problem can be worked-around by commenting out the `jvmToolchain(23)` line in `build.gradle` or by replacing `jdk23` with `temurin-bin-23` in `flake.nix`.

I have also worked around the problem by overriding the `JAVA_TOOLCHAIN_NIX_0` value in the wrapper script in the
`gradle` package and changing the value from `/nix/store/a1k4dqs487q2xnimym388bkqg99agdsl-openjdk-23.0.1+11` to 
`/nix/store/a1k4dqs487q2xnimym388bkqg99agdsl-openjdk-23.0.1+11/lib/openjdk`.

I believe the Kotlin compiler is failing to find the file `/nix/store/a1k4dqs487q2xnimym388bkqg99agdsl-openjdk-23.0.1+11/lib/openjdk/lib/jrt-fs.jar` (or something similar)


## Metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11pre646099.00d80d13810d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

## Notify maintainers

Gradle: @lorenzleutgeb @liff

jdk23: @emilazy 

I'm not sure I found all the relevant maintainers. I'm also not sure wether this issue should be resolved in `gradle` in `jdk23` (and other versions maybe) or both.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360954
