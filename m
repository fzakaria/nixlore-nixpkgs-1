From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qdirstat: patch missed lsblk
Date: Sun, 22 Jun 2025 13:46:46 +0000
Message-ID: <418993.patch.829140bcbba4@nixpkgs.nixlore.dev>
In-Reply-To: <418993@nixpkgs.nixlore.dev>
References: <418993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418993/commits/829140bcbba4d8fb6bb67e290099712f45cbb863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdirstat/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qd/qdirstat/package.nix b/pkgs/by-name/qd/qdirstat/package.nix
index e5c6366a6be3..931e54afd03e 100644
--- a/pkgs/by-name/qd/qdirstat/package.nix
+++ b/pkgs/by-name/qd/qdirstat/package.nix
@@ -8,6 +8,7 @@
   bash,
   makeWrapper,
   perlPackages,
+  util-linux,
 }:
 
 stdenv.mkDerivation rec {
@@ -38,6 +39,8 @@ stdenv.mkDerivation rec {
     substituteInPlace src/Cleanup.cpp src/cleanup-config-page.ui \
       --replace-fail /bin/bash ${bash}/bin/bash \
       --replace-fail /bin/sh ${bash}/bin/sh
+    substituteInPlace src/MountPoints.cpp \
+      --replace-fail /bin/lsblk ${util-linux}/bin/lsblk
     substituteInPlace src/StdCleanup.cpp \
       --replace-fail /bin/bash ${bash}/bin/bash
   '';
