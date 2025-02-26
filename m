From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kotlin compiler can't find "class roots" when compiling with `gradle` and `jdk23` via `javaToolchains`
Date: Wed, 26 Feb 2025 02:04:45 +0000
Message-ID: <360954.c2683707290@nixpkgs.nixlore.dev>
In-Reply-To: <360954@nixpkgs.nixlore.dev>
References: <360954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360954#issuecomment-2683707290
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that Gradle 8.10+ can run on JDK 23 (and I no longer need to run Gradle with JDK 21, and put JDK 23 in the `javaToolchains` list) I have noticed that I can switch back to `jdk23` from `temurin-bin-23` and my project still builds.

I ran some quick tests to see what fixed the problem:

1. Updating Gradle Kotlin plugin from `2.1.0` to `2.1.10` -- **NO**
2. Doing a `nix flake update` (on "unstable") -- **NO**
3. Changing the `override` from  `javaToolchains = [ jdk23 ]` to `java = jdk23` -- **YES**

So I made this PR https://github.com/msgilligan/nix-gradle-javatoolchain-kotlin-no-class-roots/pull/1/files in my reproducer project and if you check out the PR branch and follow the instructions in the `README` the build will **work**. If you revert to the `master` branch you get the same `No class roots` **error** that was originally reported.

So:

```
        (gradle.override { # THIS FAILS
             javaToolchains = [ jdk23 ]; # Put JDK 23 in Gradle's javaToolchain configuration
         })
```

Versus:

```
         (gradle.override { # THIS WORKS
              java =  jdk23 ; # Run Gradle with  JDK 23
          })
```

I'm not sure if this means it's an error in `gradle` or in `jdk23`, but it seems something is different when jdk23 is loaded via toolchains, then loaded as the VM running `gradle` itself.
