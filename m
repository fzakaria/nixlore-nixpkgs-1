From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] satellite: add updateScript
Date: Tue, 08 Apr 2025 12:03:29 +0000
Message-ID: <397071.patch.7ba4dd3fc9da@nixpkgs.nixlore.dev>
In-Reply-To: <397071@nixpkgs.nixlore.dev>
References: <397071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397071/commits/7ba4dd3fc9da82e59f4fbb1f775c8e8365db1914
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satellite/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sa/satellite/package.nix b/pkgs/by-name/sa/satellite/package.nix
index 6411512c8a69..178e11aa8af4 100644
--- a/pkgs/by-name/sa/satellite/package.nix
+++ b/pkgs/by-name/sa/satellite/package.nix
@@ -6,6 +6,7 @@
   libadwaita,
   modemmanager,
   wrapGAppsHook4,
+  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -42,6 +43,10 @@ python3.pkgs.buildPythonApplication rec {
 
   strictDeps = true;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Program for showing navigation satellite data";
     longDescription = ''
