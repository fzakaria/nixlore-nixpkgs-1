From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] php85Extensions.blackfire: mark as broken
Date: Fri, 04 Jul 2025 06:19:05 +0000
Message-ID: <422308.patch.b0b1ae7d975c@nixpkgs.nixlore.dev>
In-Reply-To: <422308@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308/commits/b0b1ae7d975ceba84c75d1c7260d583d8f89c904
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackfire/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bl/blackfire/package.nix b/pkgs/by-name/bl/blackfire/package.nix
index d90289827fa2..da0ee24714b0 100644
--- a/pkgs/by-name/bl/blackfire/package.nix
+++ b/pkgs/by-name/bl/blackfire/package.nix
@@ -7,6 +7,7 @@
   curl,
   jq,
   common-updater-scripts,
+  php,
 }:
 
 stdenv.mkDerivation rec {
@@ -115,5 +116,6 @@ stdenv.mkDerivation rec {
       "x86_64-darwin"
       "aarch64-darwin"
     ];
+    broken = lib.versionAtLeast php.version "8.5";
   };
 }
