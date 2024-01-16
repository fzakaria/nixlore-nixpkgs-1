From: "Taeer Bar-Yam" <taeer.bar-yam@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] remove separating outputs section
Date: Tue, 16 Jan 2024 14:24:45 +0000
Message-ID: <281331.patch.025a65df907e@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/025a65df907e77e3cfb4e363c16464b256f2a67e
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are caveats, and it's not actually related to this PR
---
 ...nning-nixos-tests-interactively.section.md | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index 9c8a1dff407b..33b2c036f0d2 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -24,23 +24,6 @@ back into the test driver command line upon its completion. This allows
 you to inspect the state of the VMs after the test (e.g. to debug the
 test script).
 
-## Separating outputs {#sec-nixos-test-separating-outputs}
-
-Logs from the running virtual machines get output in-line and can be disruptive
-while using the python REPL. You can separate these streams by redirecting
-stderr:
-
-```ShellSession
-$ ./result/bin/nixos-test-driver 2>machine_output`
-[...]
-````
-
-and to see the output live in another terminal:
-
-```ShellSession
-$ less -F machine_output
-```
-
 ## Shell access in interactive mode {#sec-nixos-test-shell-access}
 
 The function `<yourmachine>.shell_interact()` grants access to a shell running
@@ -129,7 +112,7 @@ first launched. Then `rebuild()` can be called without arguments.
 ```ShellSession
 $ build_cmd="nix-build . -A nixosTests.login.driverInteractive"
 $ eval $build_cmd
-$ ./result/bin/nixos-test-driver --rebuild-cmd "$build_cmd" 2>machine_output
+$ ./result/bin/nixos-test-driver --rebuild-cmd "$build_cmd"
 >>> start_all()
 [test edited in another window]
 >>> rebuild()
