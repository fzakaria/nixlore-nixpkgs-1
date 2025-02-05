From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] polaris: migrate to finalAttrs
Date: Wed, 05 Feb 2025 15:50:40 +0000
Message-ID: <379645.patch.375c8aa69ed5@nixpkgs.nixlore.dev>
In-Reply-To: <379645@nixpkgs.nixlore.dev>
References: <379645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379645/commits/375c8aa69ed5471f4a27653b08eb0510055e47bc
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/polaris/default.nix | 8 ++++----
 pkgs/servers/polaris/web.nix     | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
index 289fd8f6a900..bddbce66b96b 100644
--- a/pkgs/servers/polaris/default.nix
+++ b/pkgs/servers/polaris/default.nix
@@ -9,14 +9,14 @@
   nixosTests,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "polaris";
   version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "agersant";
     repo = "polaris";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-7VgDySL3LWEuf9ee+w3Wpv3WCNA7DBYFaMMmP7BE/rc=";
   };
 
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   # Compile-time environment variables for where to find assets needed at runtime
-  env.POLARIS_WEB_DIR = "${web-assets}/share/polaris-web";
+  env.POLARIS_WEB_DIR = "${finalAttrs.web-assets}/share/polaris-web";
 
   preCheck = ''
     # 'Err' value: Os { code: 24, kind: Uncategorized, message: "Too many open files" }
@@ -69,4 +69,4 @@ rustPlatform.buildRustPackage rec {
     platforms = lib.platforms.unix;
     mainProgram = "polaris";
   };
-}
+})
diff --git a/pkgs/servers/polaris/web.nix b/pkgs/servers/polaris/web.nix
index 64d9f39507db..86ad73918240 100644
--- a/pkgs/servers/polaris/web.nix
+++ b/pkgs/servers/polaris/web.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAtts: {
   pname = "polaris-web";
   version = "76";
 
   src = fetchFromGitHub {
     owner = "agersant";
     repo = "polaris-web";
-    tag = "build-${version}";
+    tag = "build-${finalAtts.version}";
     hash = "sha256-mGsgW6lRqCt+K2RrF2s4zhvYzH94K+GEXGUCn5ngBTY=";
   };
 
@@ -34,4 +34,4 @@ buildNpmPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ pbsds ];
   };
-}
+})
