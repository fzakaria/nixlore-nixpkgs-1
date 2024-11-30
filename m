From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] folly: add update script
Date: Sat, 30 Nov 2024 14:18:38 +0000
Message-ID: <360437.patch.ca120bbcdf8d@nixpkgs.nixlore.dev>
In-Reply-To: <360437@nixpkgs.nixlore.dev>
References: <360437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360437/commits/ca120bbcdf8d86dc29b43f350924b9e830902fe2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f86db4874da1299fe7b09c470ae618c544eaa923)
(cherry picked from commit e456bdb0cb53957eb96c9e95c30a93941f1f7ea2)
---
 pkgs/by-name/fo/folly/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 3de4d6c632a5..86f626fbce77 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -32,6 +32,8 @@
 
   follyMobile ? false,
 
+  nix-update-script,
+
   # for passthru.tests
   python3,
   watchman,
@@ -178,6 +180,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit boost;
     fmt = fmt_11;
 
+    updateScript = nix-update-script { };
+
     tests = {
       inherit watchman;
       inherit (python3.pkgs) django pywatchman;
