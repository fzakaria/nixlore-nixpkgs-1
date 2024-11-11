From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recaf: init at 2.21.14, recaf_4: init at 4.0-unstable-2024-11-03
Date: Mon, 11 Nov 2024 12:11:31 +0000
Message-ID: <354184.c2468028181@nixpkgs.nixlore.dev>
In-Reply-To: <354184@nixpkgs.nixlore.dev>
References: <354184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354184#issuecomment-2468028181
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354184`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- recaf
- recaf_4

  Logs
```
[nix-shell:~/.code/nix/nixpkgs]$ nixpkgs-review pr 354184
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs
remote: Enumerating objects: 51, done.
remote: Counting objects: 100% (40/40), done.
remote: Compressing objects: 100% (21/21), done.
remote: Total 51 (delta 29), reused 19 (delta 19), pack-reused 11 (from 1)
Unpacking objects: 100% (51/51), 268.34 KiB | 850.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   db23837a1892..3e1b0099fdba  master     -> refs/nixpkgs-review/0
$ git worktree add /Users/nartsiss/.cache/nixpkgs-review/pr-354184-4/nixpkgs 3e1b0099fdba65aa86
Preparing worktree (detached HEAD 3e1b0099fdba)
Updating files: 100% (44160/44160), done.
HEAD is now at 3e1b0099fdba python312Packages.google-cloud-iam-logging: 1.3.5 -> 1.4.0 (#354921
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixp
$ git merge --no-commit --no-ff 37fb313a83bc76324ec17cb92806996b6c313aa6
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixp
--------- Impacted packages on 'aarch64-darwin' ---------
2 packages added:
recaf (init at 2.21.14) recaf_4 (init at 4.0-unstable-2024-11-11)


$ nix build --file /nix/store/0nmjnwymxxvvq1lccjfdlar4v3qnhdph-nixpkgs-review-2.12.0/lib/python
error: builder for '/nix/store/j4crfikp5i2h2mqvj2s622j65shgfdv5-recaf-4.0-unstable-2024-11-11.d
       last 25 log lines:
       >      Searched in the following locations:
       >          https://repo.maven.apache.org/maven2/org/openjfx/javafx-controls/22.0.1/javaf
       >    > Could not find javafx-media-22.0.1-mac-aarch64.jar (org.openjfx:javafx-media:22.0
       >      Searched in the following locations:
       >          https://repo.maven.apache.org/maven2/org/openjfx/javafx-media/22.0.1/javafx-m
       >    > Could not find javafx-graphics-22.0.1-mac-aarch64.jar (org.openjfx:javafx-graphic
       >      Searched in the following locations:
       >          https://repo.maven.apache.org/maven2/org/openjfx/javafx-graphics/22.0.1/javaf
       >    > Could not find javafx-base-22.0.1-mac-aarch64.jar (org.openjfx:javafx-base:22.0.1
       >      Searched in the following locations:
       >          https://repo.maven.apache.org/maven2/org/openjfx/javafx-base/22.0.1/javafx-ba
       >
       > * Try:
       > > Run with --stacktrace option to get the stack trace.
       > > Run with --info or --debug option to get more log output.
       > > Run with --scan to get full insights.
       > > Get more help at https://help.gradle.org.
       >
       > Deprecated Gradle features were used in this build, making it incompatible with Gradle
       >
       > You can use '--warning-mode all' to show the individual deprecation warnings and deter
       >
       > For more on this, please refer to https://docs.gradle.org/8.10.2/userguide/command_lin
       >
       > BUILD FAILED in 8s
       For full logs, run 'nix log /nix/store/j4crfikp5i2h2mqvj2s622j65shgfdv5-recaf-4.0-unstab
error: builder for '/nix/store/wr9gfgann30dz1rkl5lr73g7b5hd4y4j-recaf-2.21.14-maven-deps.drv' f
       last 25 log lines:
       > [ERROR] me.coley.recaf.AssemblyCasesTest$VerifyPassCases.testTypeDiscoveryInTryCatch
       > [ERROR]   Run 1: AssemblyCasesTest$VerifyPassCases.testTypeDiscoveryInTryCatch » FileS
       > [ERROR]   Run 2: AssemblyCasesTest$VerifyPassCases.testTypeDiscoveryInTryCatch » FileS
       > [INFO]
       > [INFO]
       > [ERROR] Tests run: 361, Failures: 5, Errors: 38, Skipped: 1
       > [INFO]
       > [INFO] ------------------------------------------------------------------------
       > [INFO] BUILD FAILURE
       > [INFO] ------------------------------------------------------------------------
       > [INFO] Total time:  03:11 min
       > [INFO] Finished at: 2024-11-11T12:09:09Z
       > [INFO] ------------------------------------------------------------------------
       > [ERROR] Failed to execute goal org.apache.maven.plugins:maven-surefire-plugin:3.0.0-M4
       > [ERROR]
       > [ERROR] Please refer to /private/tmp/nix-build-recaf-2.21.14-maven-deps.drv-0/source/t
       > [ERROR] Please refer to dump files (if any exist) [date].dump, [date]-jvmRun[N].dump a
       > [ERROR] -> [Help 1]
       > [ERROR]
       > [ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
       > [ERROR] Re-run Maven using the -X switch to enable full debug logging.
       > [ERROR]
       > [ERROR] For more information about the errors and possible solutions, please read the
       > [ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoFailureException
       >
       For full logs, run 'nix log /nix/store/wr9gfgann30dz1rkl5lr73g7b5hd4y4j-recaf-2.21.14-ma
error: 1 dependencies of derivation '/nix/store/kkkjcvzhf5bl5dyv5f1zm0kfc4rximkj-recaf-2.21.14.
error: 2 dependencies of derivation '/nix/store/8wci5b97hljyyqpakjngh8m5ydxj959j-review-shell.d

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/354184

--------- Report for 'aarch64-darwin' ---------
2 packages failed to build:
recaf recaf_4

error: build log of '/nix/store/kkkjcvzhf5bl5dyv5f1zm0kfc4rximkj-recaf-2.21.14.drv^*' is not available
error: build log of '/nix/store/0j51myingwgq21g0icdvmak55c6szgdp-recaf-2.21.14' is not available
```
