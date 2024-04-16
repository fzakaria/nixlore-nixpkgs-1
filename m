From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] earlyoom: refactor and adopt
Date: Tue, 16 Apr 2024 11:23:31 +0000
Message-ID: <304527.patch.1b123a1cf340@nixpkgs.nixlore.dev>
In-Reply-To: <304527@nixpkgs.nixlore.dev>
References: <304527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304527/commits/1b123a1cf340bb8bb3f1f63bbf59e9e528b3f004
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rewrite input argset
- finalAttrs
- split outputs
- runHooks everywhere
- get rid of nested with
- meta.longDescription
---
 .../ea/earlyoom/0000-fix-dbus-path.patch      | 11 ++++
 pkgs/by-name/ea/earlyoom/fix-dbus-path.patch  | 11 ----
 pkgs/by-name/ea/earlyoom/package.nix          | 52 ++++++++++++++-----
 3 files changed, 50 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/by-name/ea/earlyoom/0000-fix-dbus-path.patch
 delete mode 100644 pkgs/by-name/ea/earlyoom/fix-dbus-path.patch

diff --git a/pkgs/by-name/ea/earlyoom/0000-fix-dbus-path.patch b/pkgs/by-name/ea/earlyoom/0000-fix-dbus-path.patch
new file mode 100644
index 000000000000..e1c10cf82f96
--- /dev/null
+++ b/pkgs/by-name/ea/earlyoom/0000-fix-dbus-path.patch
@@ -0,0 +1,11 @@
+--- a/kill.c
++++ b/kill.c
+@@ -55,7 +55,7 @@ static void notify(const char* summary, const char* body)
+     }
+     // Complete command line looks like this:
+     // dbus-send --system / net.nuetzlich.SystemNotifications.Notify 'string:summary text' 'string:and body text'
+-    execl("/usr/bin/dbus-send", "dbus-send", "--system", "/", "net.nuetzlich.SystemNotifications.Notify",
++    execlp("dbus-send", "dbus-send", "--system", "/", "net.nuetzlich.SystemNotifications.Notify",
+         summary2, body2, NULL);
+     warn("notify: exec failed: %s\n", strerror(errno));
+     exit(1);
diff --git a/pkgs/by-name/ea/earlyoom/fix-dbus-path.patch b/pkgs/by-name/ea/earlyoom/fix-dbus-path.patch
deleted file mode 100644
index e1c10cf82f96..000000000000
--- a/pkgs/by-name/ea/earlyoom/fix-dbus-path.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/kill.c
-+++ b/kill.c
-@@ -55,7 +55,7 @@ static void notify(const char* summary, const char* body)
-     }
-     // Complete command line looks like this:
-     // dbus-send --system / net.nuetzlich.SystemNotifications.Notify 'string:summary text' 'string:and body text'
--    execl("/usr/bin/dbus-send", "dbus-send", "--system", "/", "net.nuetzlich.SystemNotifications.Notify",
-+    execlp("dbus-send", "dbus-send", "--system", "/", "net.nuetzlich.SystemNotifications.Notify",
-         summary2, body2, NULL);
-     warn("notify: exec failed: %s\n", strerror(errno));
-     exit(1);
diff --git a/pkgs/by-name/ea/earlyoom/package.nix b/pkgs/by-name/ea/earlyoom/package.nix
index d1d95b4d3f95..c8cb744c3fcf 100644
--- a/pkgs/by-name/ea/earlyoom/package.nix
+++ b/pkgs/by-name/ea/earlyoom/package.nix
@@ -1,38 +1,64 @@
-{ lib, stdenv, fetchFromGitHub, pandoc, installShellFiles, withManpage ? false, nixosTests }:
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  pandoc,
+  stdenv,
+  nixosTests,
+  # Boolean flags
+  withManpage ? true,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "earlyoom";
   version = "1.7";
 
   src = fetchFromGitHub {
     owner = "rfjakob";
     repo = "earlyoom";
-    rev = "v${version}";
-    sha256 = "sha256-8YcT1TTlAet7F1U9Ginda4IApNqkudegOXqm8rnRGfc=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-8YcT1TTlAet7F1U9Ginda4IApNqkudegOXqm8rnRGfc=";
   };
 
-  nativeBuildInputs = lib.optionals withManpage [ pandoc installShellFiles ];
+  outputs = [ "out" ] ++ lib.optionals withManpage [ "man" ];
 
-  patches = [ ./fix-dbus-path.patch ];
+  patches = [ ./0000-fix-dbus-path.patch ];
 
-  makeFlags = [ "VERSION=${version}" ];
+  nativeBuildInputs = lib.optionals withManpage [
+    installShellFiles
+    pandoc
+  ];
+
+  makeFlags = [
+    "VERSION=${finalAttrs.version}"
+  ];
 
   installPhase = ''
+    runHook preInstall
     install -D earlyoom $out/bin/earlyoom
   '' + lib.optionalString withManpage ''
     installManPage earlyoom.1
+  '' + ''
+    runHook postInstall
   '';
 
   passthru.tests = {
     inherit (nixosTests) earlyoom;
   };
 
-  meta = with lib; {
+  meta = {
+    homepage = "https://github.com/rfjakob/earlyoom";
     description = "Early OOM Daemon for Linux";
+    longDescription = ''
+      earlyoom checks the amount of available memory and free swap up to 10
+      times a second (less often if there is a lot of free memory). By default
+      if both are below 10%, it will kill the largest process (highest
+      oom_score). The percentage value is configurable via command line
+      arguments.
+    '';
+    license = lib.licenses.mit;
     mainProgram = "earlyoom";
-    homepage = "https://github.com/rfjakob/earlyoom";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
   };
-}
+})
