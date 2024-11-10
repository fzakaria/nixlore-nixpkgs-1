From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recaf: init at 2.21.14, recaf_4: init at 4.0-unstable-2024-11-03
Date: Sun, 10 Nov 2024 11:00:28 +0000
Message-ID: <354184.c2466688185@nixpkgs.nixlore.dev>
In-Reply-To: <354184@nixpkgs.nixlore.dev>
References: <354184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354184#issuecomment-2466688185
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here ya go
```
nixpkgs-review pr 354184 --run $(basename $SHELL)
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/354184/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
   903f42960df7..35305f29a7e3  master     -> refs/nixpkgs-review/0
$ git worktree add /home/kiara/.cache/nixpkgs-review/pr-354184-4/nixpkgs 35305f29a7e34643a7cd6e21a0468a7b6f269bae
Preparing worktree (detached HEAD 35305f29a7e3)                                       UUpdating files: 100% (44131/44131), done.
HEAD is now at 35305f29a7e3 xar: fix Linux build on staging-next (#352507)
$ nix build --file /nix/store/88qfwfcy14r5gha7ysb8534dydp3xilb-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/kiara/.cache/nixpkgs-review/pr-354184-4/nixpkgs nixpkgs-overlays=/tmp/tmpnkh87_mg --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/kiara/.cache/nixpkgs-review/pr-354184-4/nixpkgs --argstr nixpkgs-config-path /tmp/tmpmbtap175.nix --argstr attrs-path /home/kiara/.cache/nixpkgs-review/pr-354184-4/attrs.nix
error: hash mismatch in fixed-output derivation '/nix/store/81pp6pc5fg6dp8g1yp34fkvmsi0yi8vw-source.drv':
        likely URL: https://github.com/Col-E/Recaf.git
         specified: sha256-HEeigeuo5VeG4KvEogtKbLGBm5WweEnMsBQxmpm6CdE=
            got:    sha256-37rxAxaWdJnW8ksp85pdTQZcNySSA04m1H3xyBaHw2I=
error: 1 dependencies of derivation '/nix/store/dx5p5lqf4vv3pbiqp0cnvblalz006xgx-recaf_4-4.0-unstable-2024-11-03.drv' failed to build
error: builder for '/nix/store/myw6ng50lw56fdah1y18gpp0c697hlhd-recaf-2.21.14-maven-deps.drv' failed with exit code 1;
       last 25 log lines:
       > [ERROR]   Run 2: AssemblyCasesTest$VerifyPassCases.testTypeDiscoveryInTryCatch ? FileSystem /va...
       > [INFO]
       > [ERROR]   CompilerTest.testDebug:75 ? IllegalState java.nio.file.FileSystemException: /v...
       > [ERROR]   CompilerTest.testInner:44 ? IllegalState java.nio.file.FileSystemException: /v...
       > [INFO]
       > [ERROR] Tests run: 363, Failures: 5, Errors: 40, Skipped: 1
       > [INFO]
       > [INFO] ------------------------------------------------------------------------
       > [INFO] BUILD FAILURE
       > [INFO] ------------------------------------------------------------------------
       > [INFO] Total time:  01:55 min
       > [INFO] Finished at: 2024-11-10T08:49:18Z
       > [INFO] ------------------------------------------------------------------------
       > [ERROR] Failed to execute goal org.apache.maven.plugins:maven-surefire-plugin:3.0.0-M4:test (default-test) on project recaf: There are test failures.
       > [ERROR]
       > [ERROR] Please refer to /tmp/nix-build-recaf-2.21.14-maven-deps.drv-0/source/target/surefire-reports for the individual test results.
       > [ERROR] Please refer to dump files (if any exist) [date].dump, [date]-jvmRun[N].dump and [date].dumpstream.
       > [ERROR] -> [Help 1]
       > [ERROR]
       > [ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
       > [ERROR] Re-run Maven using the -X switch to enable full debug logging.
       > [ERROR]
       > [ERROR] For more information about the errors and possible solutions, please read the following articles:
       > [ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoFailureException
       >
       For full logs, run 'nix log /nix/store/myw6ng50lw56fdah1y18gpp0c697hlhd-recaf-2.21.14-maven-deps.drv'.
error: 1 dependencies of derivation '/nix/store/7n8na0b2cvac3awnh7ana0ibjw2kqsmn-recaf-2.21.14.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ysz5clszmnx996ac56y82w2khgqg48d5-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/354184

2 packages failed to build:
recaf recaf_4

error: build log of '/nix/store/7n8na0b2cvac3awnh7ana0ibjw2kqsmn-recaf-2.21.14.drv^*' is not available
error: build log of '/nix/store/lsyah5l5w3nk9z7pxsprf8kdnmayg6gx-recaf-2.21.14' is not available
error: build log of '/nix/store/dx5p5lqf4vv3pbiqp0cnvblalz006xgx-recaf_4-4.0-unstable-2024-11-03.drv^*' is not available
error: build log of '/nix/store/k63dhl90j543rfhh5cs1a5qici6vl0jm-recaf_4-4.0-unstable-2024-11-03' is not available
$ /nix/store/ixjixjj9f1k7h8rqab8frjhl6gm8k466-nix-2.18.8/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/kiara/.cache/nixpkgs-review/pr-354184-4/nixpkgs --argstr nixpkgs-config-path /tmp/tmpmbtap175.nix --argstr attrs-path /home/kiara/.cache/nixpkgs-review/pr-354184-4/attrs.nix --nix-path nixpkgs=/home/kiara/.cache/nixpkgs-review/pr-354184-4/nixpkgs nixpkgs-overlays=/tmp/tmpnkh87_mg /nix/store/88qfwfcy14r5gha7ysb8534dydp3xilb-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --run zsh
```
