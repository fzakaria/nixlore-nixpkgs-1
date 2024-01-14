From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mpc-qt: add update script
Date: Sun, 14 Jan 2024 14:35:20 +0000
Message-ID: <280943.patch.95f0a9ed4c5a@nixpkgs.nixlore.dev>
In-Reply-To: <280943@nixpkgs.nixlore.dev>
References: <280943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280943/commits/95f0a9ed4c5a7cb4581c9efa16a5097be72b212b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpc-qt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/video/mpc-qt/default.nix b/pkgs/applications/video/mpc-qt/default.nix
index c9ac696e1971..8fdf58f1df60 100644
--- a/pkgs/applications/video/mpc-qt/default.nix
+++ b/pkgs/applications/video/mpc-qt/default.nix
@@ -7,6 +7,7 @@
 , qtx11extras
 , qttools
 , mpv
+, gitUpdater
 }:
 
 mkDerivation rec {
@@ -35,6 +36,8 @@ mkDerivation rec {
     "QMAKE_LUPDATE=${qttools.dev}/bin/lupdate"
   ];
 
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
   meta = with lib; {
     description = "Media Player Classic Qute Theater";
     homepage = "https://mpc-qt.github.io";
