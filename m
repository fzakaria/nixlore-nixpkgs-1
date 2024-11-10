From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recaf: init at 2.21.14, recaf_4: init at 4.0-unstable-2024-11-03
Date: Sun, 10 Nov 2024 11:43:51 +0000
Message-ID: <354184.c2466701298@nixpkgs.nixlore.dev>
In-Reply-To: <354184@nixpkgs.nixlore.dev>
References: <354184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354184#issuecomment-2466701298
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
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/354184/head:refs/nixpkgs-review/1
$ git worktree add /Users/nartsiss/.cache/nixpkgs-review/pr-354184-2/nixpkgs 00cd61f517aa325478e9f743d572f65d2bbcb16a
Preparing worktree (detached HEAD 00cd61f517aa)
Updating files: 100% (44136/44136), done.
HEAD is now at 00cd61f517aa cartridges: 2.9.3 -> 2.10.1 (#354306)
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/nartsiss/.cache/nixpkgs-review/pr-354184-2/nixpkgs nixpkgs-overlays=/private/tmp/nix-shell-64071-0/tmpqjc06299 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 008536f72363a7115731808c61d04bb97822c10f
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/nartsiss/.cache/nixpkgs-review/pr-354184-2/nixpkgs nixpkgs-overlays=/private/tmp/nix-shell-64071-0/tmpqjc06299 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'aarch64-darwin' ---------
2 packages added:
recaf (init at 2.21.14) recaf_4 (init at 4.0-unstable-2024-11-03)


$ nix build --file /nix/store/0nmjnwymxxvvq1lccjfdlar4v3qnhdph-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/Users/nartsiss/.cache/nixpkgs-review/pr-354184-2/nixpkgs nixpkgs-overlays=/private/tmp/nix-shell-64071-0/tmpqjc06299' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --argstr local-system aarch64-darwin --argstr nixpkgs-path /Users/nartsiss/.cache/nixpkgs-review/pr-354184-2/nixpkgs --argstr nixpkgs-config-path /private/tmp/nix-shell-64071-0/tmpqnk7w2p2.nix --argstr attrs-path /Users/nartsiss/.cache/nixpkgs-review/pr-354184-2/attrs.nix
error: hash mismatch in fixed-output derivation '/nix/store/28ixrxwhi4livn3i7p24aqpmjb9fbzfa-source.drv':
         specified: sha256-HEeigeuo5VeG4KvEogtKbLGBm5WweEnMsBQxmpm6CdE=
            got:    sha256-37rxAxaWdJnW8ksp85pdTQZcNySSA04m1H3xyBaHw2I=
error: 1 dependencies of derivation '/nix/store/g1daw1gclyc90xifsc1whaxrs551zmza-recaf-4.0-unstable-2024-11-03.drv' failed to build
error: builder for '/nix/store/jklbv68ffd0lw3wq95hg2l7b56j86ssh-recaf-2.21.14-maven-deps.drv' failed with exit code 1;
       last 25 log lines:
       > [ERROR]   Run 2: AssemblyCasesTest$VerifyPassCases.testTypeDiscoveryInTryCatch » FileSystem /va...
       > [INFO]
       > [ERROR]   CompilerTest.testDebug:75 » IllegalState java.nio.file.FileSystemException: /v...
       > [ERROR]   CompilerTest.testInner:44 » IllegalState java.nio.file.FileSystemException: /v...
       > [INFO]
       > [ERROR] Tests run: 363, Failures: 5, Errors: 40, Skipped: 1
       > [INFO]
       > [INFO] ------------------------------------------------------------------------
       > [INFO] BUILD FAILURE
       > [INFO] ------------------------------------------------------------------------
       > [INFO] Total time:  03:47 min
       > [INFO] Finished at: 2024-11-10T11:35:36Z
       > [INFO] ------------------------------------------------------------------------
       > [ERROR] Failed to execute goal org.apache.maven.plugins:maven-surefire-plugin:3.0.0-M4:test (default-test) on project recaf: There are test failures.
       > [ERROR]
       > [ERROR] Please refer to /private/tmp/nix-build-recaf-2.21.14-maven-deps.drv-0/source/target/surefire-reports for the individual test results.
       > [ERROR] Please refer to dump files (if any exist) [date].dump, [date]-jvmRun[N].dump and [date].dumpstream.
       > [ERROR] -> [Help 1]
       > [ERROR]
       > [ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
       > [ERROR] Re-run Maven using the -X switch to enable full debug logging.
       > [ERROR]
       > [ERROR] For more information about the errors and possible solutions, please read the following articles:
       > [ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoFailureException
       >
       For full logs, run 'nix log /nix/store/jklbv68ffd0lw3wq95hg2l7b56j86ssh-recaf-2.21.14-maven-deps.drv'.
error: 1 dependencies of derivation '/nix/store/ibr19jwnpjcfk22agzavwxsczgsj0agn-recaf-2.21.14.drv' failed to build
error: 2 dependencies of derivation '/nix/store/dxjy3hw6y62sjp5d6cv45wjvhicxr0zs-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/354184

--------- Report for 'aarch64-darwin' ---------
2 packages failed to build:
recaf recaf_4

error: build log of '/nix/store/ibr19jwnpjcfk22agzavwxsczgsj0agn-recaf-2.21.14.drv^*' is not available
error: build log of '/nix/store/46walji43d51ra1dgk6hy5y1s9c5nayr-recaf-2.21.14' is not available
error: build log of '/nix/store/g1daw1gclyc90xifsc1whaxrs551zmza-recaf-4.0-unstable-2024-11-03.drv^*' is not available
error: build log of '/nix/store/5kidfrl4kaihj6sxrcaiabrwykw376hn-recaf-4.0-unstable-2024-11-03' is not available

$ /nix/store/l0iz929mplgf6pkk8pwf1aw10zigk1x4-nix-2.24.10/bin/nix-shell --argstr local-system aarch64-darwin --argstr nixpkgs-path /Users/nartsiss/.cache/nixpkgs-review/pr-354184-2/nixpkgs --argstr nixpkgs-config-path /private/tmp/nix-shell-64071-0/tmpqnk7w2p2.nix --argstr attrs-path /Users/nartsiss/.cache/nixpkgs-review/pr-354184-2/attrs.nix --nix-path 'nixpkgs=/Users/nartsiss/.cache/nixpkgs-review/pr-354184-2/nixpkgs nixpkgs-overlays=/private/tmp/nix-shell-64071-0/tmpqjc06299' /nix/store/0nmjnwymxxvvq1lccjfdlar4v3qnhdph-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
```
