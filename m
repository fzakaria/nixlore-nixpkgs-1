From: "A1ca7raz" <7345998+A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dmlive: add mime desktop
Date: Sun, 23 Feb 2025 19:22:33 +0000
Message-ID: <384589.patch.06309a1c6c19@nixpkgs.nixlore.dev>
In-Reply-To: <384589@nixpkgs.nixlore.dev>
References: <384589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384589/commits/06309a1c6c19ed021e1d73a7f8c0cd974e38296f
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmlive/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/dm/dmlive/package.nix b/pkgs/by-name/dm/dmlive/package.nix
index bbefafaad460..68158f7ec19d 100644
--- a/pkgs/by-name/dm/dmlive/package.nix
+++ b/pkgs/by-name/dm/dmlive/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchurl,
   pkg-config,
   makeWrapper,
   openssl,
@@ -10,6 +11,13 @@
   nodejs,
 }:
 
+let
+  desktop = fetchurl {
+    url = "https://github.com/THMonster/Revda/raw/e1c236f6f940443419b6202735b6f8a0c9cdbe8b/misc/dmlive-mime.desktop";
+    hash = "sha256-k4h0cSfjuTZAYLjbaTfcye1aC5obd6D3tAZjgBV8xCI=";
+  };
+in
+
 rustPlatform.buildRustPackage {
   pname = "dmlive";
   version = "5.5.7-unstable-2025-01-25";
@@ -41,6 +49,7 @@ rustPlatform.buildRustPackage {
         nodejs
       ]
     }"
+    install -Dm644 ${desktop} $out/share/applications/dmlive-mime.desktop
   '';
 
   env.OPENSSL_NO_VENDOR = true;
