From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: 256.10 -> 256.16
Date: Sat, 31 May 2025 07:00:29 +0000
Message-ID: <412578.patch.b6ec2665f7b8@nixpkgs.nixlore.dev>
In-Reply-To: <412578@nixpkgs.nixlore.dev>
References: <412578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412578/commits/b6ec2665f7b8b37a3b3e0def70af08886fb74c3f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/systemd/systemd/compare/v256.10...v256.16

fixes CVE-2025-4598
---
 pkgs/os-specific/linux/systemd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index f454f006b16c..4524070b36c5 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -188,7 +188,7 @@ assert withBootloader -> withEfi;
 let
   wantCurl = withRemote || withImportd;
   wantGcrypt = withResolved || withImportd;
-  version = "256.10";
+  version = "256.16";
 
   # Use the command below to update `releaseTimestamp` on every (major) version
   # change. More details in the commentary at mesonFlags.
@@ -206,7 +206,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "systemd";
     repo = "systemd";
     rev = "v${version}";
-    hash = "sha256-RkdY/KnbQcqSx+Ey7YjAbTwCnHZspBqt6rbclgxW0lE=";
+    hash = "sha256-vNh5VMPX3YmD2+utWgVe09tl4GJ0iuYrH2mFnHRt2Kc=";
   };
 
   # On major changes, or when otherwise required, you *must* :
