From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fdroidserver: refactor
Date: Sat, 06 Jul 2024 18:29:03 +0000
Message-ID: <325093.patch.f97b7bd453b9@nixpkgs.nixlore.dev>
In-Reply-To: <325093@nixpkgs.nixlore.dev>
References: <325093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325093/commits/f97b7bd453b90fd0824a36e08cd56ad53a3e03ae
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fdroidserver/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
index c48ec0f1445e..00bf04a08df6 100644
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ b/pkgs/development/tools/fdroidserver/default.nix
@@ -25,9 +25,13 @@
   yamllint,
 }:
 
-buildPythonApplication rec {
-  pname = "fdroidserver";
+let
   version = "unstable-2023-10-23";
+in
+buildPythonApplication {
+  pname = "fdroidserver";
+  inherit version;
+
   format = "setuptools";
 
   src = fetchFromGitLab {
@@ -99,12 +103,12 @@ buildPythonApplication rec {
 
   pythonImportsCheck = [ "fdroidserver" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://gitlab.com/fdroid/fdroidserver";
     changelog = "https://gitlab.com/fdroid/fdroidserver/-/blob/${version}/CHANGELOG.md";
     description = "Server and tools for F-Droid, the Free Software repository system for Android";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
       linsui
       jugendhacker
     ];
