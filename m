From: "Taeer Bar-Yam" <taeer.bar-yam@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] reasonable default for --rebuild-exe
Date: Tue, 16 Jan 2024 14:24:49 +0000
Message-ID: <281331.patch.770bf1ce88ac@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/770bf1ce88acf806f7f260c804991420e0d27772
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...nning-nixos-tests-interactively.section.md | 23 ++++++++-----------
 nixos/lib/testing/driver.nix                  |  7 ++++++
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index 097ac567a66c..33b2c036f0d2 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -98,32 +98,27 @@ command at the python REPL will update the running driver based on the
 executable produced by the command provided.
 
 ```py
->>> rebuild("nix-build . -A nixosTests.login.driverInteractive", exe="./result/bin/nixos-test-driver")
+>>> rebuild("nix-build . -A nixosTests.login.driverInteractive")
 ```
 
-You can also specify the arguments at the command line when the driver is first
-launched. Then `rebuild()` can be called without arguments.
+By default the new `nixos-test-driver` executable is assumed to be located at
+the same place the running driver was launched from. This works when the
+`result/` symlink is updated to point at the new derivation output. If needed, the path
+can be overridden with the `exe` parameter to `rebuild()`.
+
+You can also specify the rebuild command at the command line when the driver is
+first launched. Then `rebuild()` can be called without arguments.
 
 ```ShellSession
 $ build_cmd="nix-build . -A nixosTests.login.driverInteractive"
-$ exe="./result/bin/nixos-test-driver"
 $ eval $build_cmd
-$ eval $exe --rebuild-cmd "$build_cmd" --rebuild-exe "$exe"
+$ ./result/bin/nixos-test-driver --rebuild-cmd "$build_cmd"
 >>> start_all()
 [test edited in another window]
 >>> rebuild()
 [new configurations deployed to VMs]
 ```
 
-Or using the special `rebuildCmd` and `rebuildExe` environment variables:
-
-```ShellSession
-$ export rebuildCmd="nix-build . -A nixosTests.login.driverInteractive"
-$ export rebuildExe="./result/bin/nixos-test-driver"
-$ eval $rebuildCmd && eval $rebuildExe
->>> rebuild()
-```
-
 ## Interactive-only test configuration {#sec-nixos-test-interactive-configuration}
 
 The `.driverInteractive` attribute combines the regular test configuration with
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index 01ca17fd1382..33bbab0369e8 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -97,6 +97,13 @@ let
           --set globalTimeout "${toString config.globalTimeout}" \
           --set vlans '${toString vlans}' \
           ${lib.escapeShellArgs (lib.concatMap (arg: ["--add-flags" arg]) config.extraDriverArgs)}
+
+        # `--set rebuildExe $0` would substitute $0 when wrapProgram is called
+        # `--set rebuildExe '$0'` would set rebuildExe to the literal string '$0'
+        # wrapProgram doesn't have a mechanism for setting one variable to the
+        # value of another variable at runtime. So we use sed to add
+        # `export rebuildExe="$0"` to the second-to-last line of the file (before exec)
+        sed -i "$(wc -l < $out/bin/nixos-test-driver)"'i\export rebuildExe="$0"\' $out/bin/nixos-test-driver
       '';
 
 in
