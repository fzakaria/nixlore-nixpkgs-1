From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: 2024-03-13 -> 2025-01-22 (JDK 23)
Date: Fri, 21 Feb 2025 21:54:26 +0000
Message-ID: <384028.c2675625660@nixpkgs.nixlore.dev>
In-Reply-To: <384028@nixpkgs.nixlore.dev>
References: <384028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384028#issuecomment-2675625660
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build .#jextract` is _failing_ on `aarch64-linux`:

```
> >Task :createJextractJmod FAILED
> Error: path not found: /build/source/build/jmod_inputs/libs
```

The full error is:

```
error: builder for '/nix/store/vl7cvyg5hqm844k71apzay45g3fc3ic1-jextract-unstable-2025-01-22.drv' failed with exit code 1;
       last 25 log lines:
       > To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.12.1/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
       > Daemon will be stopped at the end of the build
       > > Task :copyLibClang
       > > Task :compileJava
       > > Task :processResources
       > > Task :classes
       > > Task :jar
       >
       > > Task :createJextractJmod FAILED
       > Error: path not found: /build/source/build/jmod_inputs/libs
       >
       > FAILURE: Build failed with an exception.
       >
       > * What went wrong:
       > Execution failed for task ':createJextractJmod'.
       > > Process 'command '/nix/store/4mbz2idbwclcsq644w75h0y6ciwpxaxr-openjdk-23.0.1+11/bin/jmod'' finished with non-zero exit value 2
       >
       > * Try:
       > > Run with --stacktrace option to get the stack trace.
       > > Run with --info or --debug option to get more log output.
       > > Run with --scan to get full insights.
       > > Get more help at https://help.gradle.org.
       >
       > BUILD FAILED in 6s
       > 5 actionable tasks: 5 executed
       For full logs, run 'nix log /nix/store/vl7cvyg5hqm844k71apzay45g3fc3ic1-jextract-unstable-2025-01-22.drv'.
```
