From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuna: patch executable path
Date: Sat, 17 Aug 2024 08:27:55 +0000
Message-ID: <335320.patch.8c1c9b244626@nixpkgs.nixlore.dev>
In-Reply-To: <335320@nixpkgs.nixlore.dev>
References: <335320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335320/commits/8c1c9b2446266d7865b02375adad758c818f7a3f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tuna/default.nix |  6 +++++-
 pkgs/os-specific/linux/tuna/paths.patch | 15 +++++++++++++++
 2 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/tuna/paths.patch

diff --git a/pkgs/os-specific/linux/tuna/default.nix b/pkgs/os-specific/linux/tuna/default.nix
index 18b907aacb13..ee48298960d8 100644
--- a/pkgs/os-specific/linux/tuna/default.nix
+++ b/pkgs/os-specific/linux/tuna/default.nix
@@ -18,6 +18,10 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-t10CxtwnTOg1uQgm6mTrNUIU8LkXJ3BkTycjWteQvuU=";
   };
 
+  patches = [
+    ./paths.patch
+  ];
+
   postPatch = ''
     mv tuna-cmd.py tuna/cmd.py
 
@@ -26,7 +30,7 @@ python3.pkgs.buildPythonApplication rec {
                      'packages = ["tuna", "tuna/gui"], entry_points={"console_scripts":["tuna=tuna.cmd:main"]},'
 
     substituteInPlace tuna/tuna_gui.py \
-      --replace-fail "self.binpath + 'pkexec'" "'/run/wrappers/bin/pkexec'" \
+      --replace-fail "@tuna@" "$out/bin/tuna" \
       --replace-fail 'tuna_glade_dirs = [".", "tuna", "/usr/share/tuna"]' "tuna_glade_dirs = [ \"$out/share/tuna\" ]"
   '';
 
diff --git a/pkgs/os-specific/linux/tuna/paths.patch b/pkgs/os-specific/linux/tuna/paths.patch
new file mode 100644
index 000000000000..337eb476b421
--- /dev/null
+++ b/pkgs/os-specific/linux/tuna/paths.patch
@@ -0,0 +1,15 @@
+diff --git a/tuna/tuna_gui.py b/tuna/tuna_gui.py
+index cefee4a..135290e 100755
+--- a/tuna/tuna_gui.py
++++ b/tuna/tuna_gui.py
+@@ -154,9 +154,7 @@ class main_gui:
+     def check_root(self):
+         if os.getuid() == 0:
+             return False
+-        self.binpath = sys.executable.strip(os.path.basename(sys.executable))
+-        os.execv(self.binpath + 'pkexec',
+-                 [sys.executable] + [self.binpath + 'tuna'] + sys.argv[1:])
++        os.execvp('pkexec', ['@tuna@'] + sys.argv[1:])
+         return True
+ 
+     def check_env(self):
