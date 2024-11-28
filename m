From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] onionshare: add update script
Date: Thu, 28 Nov 2024 16:19:52 +0000
Message-ID: <359885.patch.d61106e5093c@nixpkgs.nixlore.dev>
In-Reply-To: <359885@nixpkgs.nixlore.dev>
References: <359885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359885/commits/d61106e5093c7d45cab8e97b4658fb7bfe681cd7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onionshare/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/on/onionshare/package.nix b/pkgs/by-name/on/onionshare/package.nix
index fc8ba2673dcc..4b36c4ca5f01 100644
--- a/pkgs/by-name/on/onionshare/package.nix
+++ b/pkgs/by-name/on/onionshare/package.nix
@@ -13,6 +13,8 @@
 
   fetchpatch,
   versionCheckHook,
+  gitUpdater,
+  onionshare-gui,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "onionshare-cli";
@@ -119,6 +121,13 @@ python3Packages.buildPythonApplication rec {
 
   __darwinAllowLocalNetworking = true;
 
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      inherit onionshare-gui;
+    };
+  };
+
   meta = {
     description = "Securely and anonymously send and receive files";
     longDescription = ''
