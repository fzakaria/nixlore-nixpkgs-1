From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.drkonqi: provide eu-unstrip
Date: Tue, 24 Jun 2025 12:44:22 +0000
Message-ID: <419554.patch.902aeaeb8529@nixpkgs.nixlore.dev>
In-Reply-To: <419554@nixpkgs.nixlore.dev>
References: <419554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419554/commits/902aeaeb8529c5475b21db5a98972d07456c1270
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/drkonqi/default.nix          |  4 +-
 pkgs/kde/plasma/drkonqi/gdb-path.patch       | 36 --------------
 pkgs/kde/plasma/drkonqi/hardcode-paths.patch | 49 ++++++++++++++++++++
 3 files changed, 52 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/kde/plasma/drkonqi/gdb-path.patch
 create mode 100644 pkgs/kde/plasma/drkonqi/hardcode-paths.patch

diff --git a/pkgs/kde/plasma/drkonqi/default.nix b/pkgs/kde/plasma/drkonqi/default.nix
index 965ba59b308d..9ae29a108057 100644
--- a/pkgs/kde/plasma/drkonqi/default.nix
+++ b/pkgs/kde/plasma/drkonqi/default.nix
@@ -2,6 +2,7 @@
   mkKdeDerivation,
   pkg-config,
   systemd,
+  elfutils,
   gdb,
   python3,
   replaceVars,
@@ -20,8 +21,9 @@ mkKdeDerivation {
   pname = "drkonqi";
 
   patches = [
-    (replaceVars ./gdb-path.patch {
+    (replaceVars ./hardcode-paths.patch {
       gdb = "${gdb'}/bin/gdb";
+      eu-unstrip = "${elfutils}/bin/eu-unstrip";
     })
   ];
 
diff --git a/pkgs/kde/plasma/drkonqi/gdb-path.patch b/pkgs/kde/plasma/drkonqi/gdb-path.patch
deleted file mode 100644
index 620a0c9ce9d1..000000000000
--- a/pkgs/kde/plasma/drkonqi/gdb-path.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/src/debugger.cpp b/src/debugger.cpp
-index 946bdd12..5c24b371 100644
---- a/src/debugger.cpp
-+++ b/src/debugger.cpp
-@@ -36,12 +36,12 @@ QList<Debugger> Debugger::availableInternalDebuggers(const QString &backend)
-         result.push_back(std::make_shared<Data>(
-             Data{.displayName = i18nc("@label the debugger called GDB", "GDB"),
-                  .codeName = u"gdb"_s,
--                 .tryExec = u"gdb"_s,
-+                 .tryExec = u"@gdb@"_s,
-                  .backendData =
--                     BackendData{.command = u"gdb -nw -n -batch -x %preamblefile -x %tempfile -p %pid %execpath"_s,
-+                     BackendData{.command = u"@gdb@ -nw -n -batch -x %preamblefile -x %tempfile -p %pid %execpath"_s,
-                                  .supportsCommandWithSymbolResolution = true,
-                                  .commandWithSymbolResolution =
--                                     u"gdb -nw -n -batch --init-eval-command='set debuginfod enabled on' -x %preamblefile -x %tempfile -p %pid %execpath"_s,
-+                                     u"@gdb@ -nw -n -batch --init-eval-command='set debuginfod enabled on' -x %preamblefile -x %tempfile -p %pid %execpath"_s,
-                                  .backtraceBatchCommands = u"thread\nthread apply all bt"_s,
-                                  .preambleCommands = expandCommand(
-                                      u"gdb"_s,
-@@ -63,12 +63,12 @@ QList<Debugger> Debugger::availableInternalDebuggers(const QString &backend)
-             Data{
-                 .displayName = i18nc("@label the debugger called GDB", "GDB"),
-                 .codeName = u"gdb"_s,
--                .tryExec = u"gdb"_s,
-+                .tryExec = u"@gdb@"_s,
-                 .backendData = BackendData{
--                    .command = u"gdb --nw --nx --batch --command=%preamblefile --command=%tempfile --core=%corefile %execpath"_s,
-+                    .command = u"@gdb@ --nw --nx --batch --command=%preamblefile --command=%tempfile --core=%corefile %execpath"_s,
-                     .supportsCommandWithSymbolResolution = true,
-                     .commandWithSymbolResolution =
--                        u"gdb --nw --nx --batch --init-eval-command='set debuginfod enabled on' --command=%preamblefile --command=%tempfile --core=%corefile %execpath"_s,
-+                        u"@gdb@ --nw --nx --batch --init-eval-command='set debuginfod enabled on' --command=%preamblefile --command=%tempfile --core=%corefile %execpath"_s,
-                     .backtraceBatchCommands = u"thread\nthread apply all bt"_s,
-                     .preambleCommands = expandCommand(
-                         u"gdb"_s,
diff --git a/pkgs/kde/plasma/drkonqi/hardcode-paths.patch b/pkgs/kde/plasma/drkonqi/hardcode-paths.patch
new file mode 100644
index 000000000000..f428524b12b1
--- /dev/null
+++ b/pkgs/kde/plasma/drkonqi/hardcode-paths.patch
@@ -0,0 +1,49 @@
+diff --git a/src/data/gdb_preamble/preamble.py b/src/data/gdb_preamble/preamble.py
+index 4855231b5..a488025c1 100644
+--- a/src/data/gdb_preamble/preamble.py
++++ b/src/data/gdb_preamble/preamble.py
+@@ -773,7 +773,7 @@ def resolve_modules():
+     # core doesn't contain one. That makes the ids a bit unreliable but still better than nothing I suppose.
+     # Ultimately we'll want to use gdb here.
+     # https://sourceware.org/bugzilla/show_bug.cgi?id=32844
+-    output = get_stdout(['eu-unstrip', "--list-only", f"--core={corefile}"], env=env)
++    output = get_stdout(['@eu-unstrip@', "--list-only", f"--core={corefile}"], env=env)
+     for line in output.splitlines():
+         image = CoreImage(line)
+         if image.valid:
+diff --git a/src/debugger.cpp b/src/debugger.cpp
+index 946bdd12e..5c24b3713 100644
+--- a/src/debugger.cpp
++++ b/src/debugger.cpp
+@@ -36,12 +36,12 @@ QList<Debugger> Debugger::availableInternalDebuggers(const QString &backend)
+         result.push_back(std::make_shared<Data>(
+             Data{.displayName = i18nc("@label the debugger called GDB", "GDB"),
+                  .codeName = u"gdb"_s,
+-                 .tryExec = u"gdb"_s,
++                 .tryExec = u"@gdb@"_s,
+                  .backendData =
+-                     BackendData{.command = u"gdb -nw -n -batch -x %preamblefile -x %tempfile -p %pid %execpath"_s,
++                     BackendData{.command = u"@gdb@ -nw -n -batch -x %preamblefile -x %tempfile -p %pid %execpath"_s,
+                                  .supportsCommandWithSymbolResolution = true,
+                                  .commandWithSymbolResolution =
+-                                     u"gdb -nw -n -batch --init-eval-command='set debuginfod enabled on' -x %preamblefile -x %tempfile -p %pid %execpath"_s,
++                                     u"@gdb@ -nw -n -batch --init-eval-command='set debuginfod enabled on' -x %preamblefile -x %tempfile -p %pid %execpath"_s,
+                                  .backtraceBatchCommands = u"thread\nthread apply all bt"_s,
+                                  .preambleCommands = expandCommand(
+                                      u"gdb"_s,
+@@ -63,12 +63,12 @@ QList<Debugger> Debugger::availableInternalDebuggers(const QString &backend)
+             Data{
+                 .displayName = i18nc("@label the debugger called GDB", "GDB"),
+                 .codeName = u"gdb"_s,
+-                .tryExec = u"gdb"_s,
++                .tryExec = u"@gdb@"_s,
+                 .backendData = BackendData{
+-                    .command = u"gdb --nw --nx --batch --command=%preamblefile --command=%tempfile --core=%corefile %execpath"_s,
++                    .command = u"@gdb@ --nw --nx --batch --command=%preamblefile --command=%tempfile --core=%corefile %execpath"_s,
+                     .supportsCommandWithSymbolResolution = true,
+                     .commandWithSymbolResolution =
+-                        u"gdb --nw --nx --batch --init-eval-command='set debuginfod enabled on' --command=%preamblefile --command=%tempfile --core=%corefile %execpath"_s,
++                        u"@gdb@ --nw --nx --batch --init-eval-command='set debuginfod enabled on' --command=%preamblefile --command=%tempfile --core=%corefile %execpath"_s,
+                     .backtraceBatchCommands = u"thread\nthread apply all bt"_s,
+                     .preambleCommands = expandCommand(
+                         u"gdb"_s,
