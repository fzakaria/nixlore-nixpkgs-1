From: "RemcoSchrijver" <remco.schrijver@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains.aqua: init at 2024.1
Date: Tue, 16 Apr 2024 09:44:03 +0000
Message-ID: <304506.patch.ba6371aec152@nixpkgs.nixlore.dev>
In-Reply-To: <304506@nixpkgs.nixlore.dev>
References: <304506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304506/commits/ba6371aec152470ac63b196b024fe203f09b2b06
X-GitHub-Login: RemcoSchrijver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on request: https://github.com/NixOS/nixpkgs/issues/302799
---
 pkgs/applications/editors/jetbrains/bin/ides.json | 11 +++++++++++
 pkgs/applications/editors/jetbrains/default.nix   |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/bin/ides.json b/pkgs/applications/editors/jetbrains/bin/ides.json
index b503a7c6759c..fb3fd56149e4 100644
--- a/pkgs/applications/editors/jetbrains/bin/ides.json
+++ b/pkgs/applications/editors/jetbrains/bin/ides.json
@@ -1,4 +1,15 @@
 {
+  "aqua": {
+    "product": "Aqua",
+    "wmClass": "jetbrains-aqua",
+    "meta": {
+      "isOpenSource": false,
+      "description": "Test automation IDE from JetBrains",
+      "maintainers": [ "remcoschrijver" ],
+      "longDescription": "Aqua is a test automation IDE from jetbrains that can deal with many languages and frameworks to improve your test workflows. Has support for popular testing frameworks like Selenium, Cypress, and Playwright.",
+      "homepage": "https://www.jetbrains.com/aqua/"
+    }
+  },
   "clion": {
     "product": "CLion",
     "wmClass": "jetbrains-clion",
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index fa055bd83050..10d30c53de59 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -97,6 +97,8 @@ in
 rec {
   # Sorted alphabetically
 
+  aqua = mkJetBrainsProduct { pname = "aqua"; extraBuildInputs = [ stdenv.cc.cc lldb ]; };
+
   clion = (mkJetBrainsProduct {
     pname = "clion";
     extraBuildInputs = lib.optionals (stdenv.isLinux) [
