From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.adb-shell: skip tests on 3.13 for now
Date: Tue, 07 Jan 2025 14:00:31 +0000
Message-ID: <371204.c2575363693@nixpkgs.nixlore.dev>
In-Reply-To: <371204@nixpkgs.nixlore.dev>
References: <371204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371204#issuecomment-2575363693
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/development/python-modules/adb-shell/default.nix b/pkgs/development/python-modules/adb-shell/default.nix
index b37440c51c8b..70d7f12e2e23 100644
--- a/pkgs/development/python-modules/adb-shell/default.nix
+++ b/pkgs/development/python-modules/adb-shell/default.nix
@@ -50,6 +50,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "adb_shell" ];
 
+  preCheck = ''
+    # ignore Python 3.13 warning
+    # FutureWarning: functools.partial will be a method descriptor in future Python versions
+    substituteInPlace tests/async_wrapper.py \
+      --replace-fail 'if warns:' 'if False:'
+  '';
+
   meta = with lib; {
     description = "Python implementation of ADB with shell and FileSync functionality";
     homepage = "https://github.com/JeffLIrion/adb_shell";
```
would have been sufficient
