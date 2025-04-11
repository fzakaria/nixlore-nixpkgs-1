From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qmmp: fix kwin script
Date: Fri, 11 Apr 2025 01:58:51 +0000
Message-ID: <397854.patch.29cbd49b11bb@nixpkgs.nixlore.dev>
In-Reply-To: <397854@nixpkgs.nixlore.dev>
References: <397854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397854/commits/29cbd49b11bb7c75bfea0cd3de9f2434a92f1656
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmmp/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/qm/qmmp/package.nix b/pkgs/by-name/qm/qmmp/package.nix
index 237df0af8852..3074ecbe2f3a 100644
--- a/pkgs/by-name/qm/qmmp/package.nix
+++ b/pkgs/by-name/qm/qmmp/package.nix
@@ -5,6 +5,7 @@
   cmake,
   pkg-config,
   qt6,
+  libsForQt5,
   # transports
   curl,
   libmms,
@@ -107,6 +108,12 @@ stdenv.mkDerivation (finalAttrs: {
     libsamplerate
   ];
 
+  postInstall = ''
+    substituteInPlace $out/share/qmmp/scripts/kwin.sh \
+      --replace-fail 'kreadconfig5' '${libsForQt5.kconfig}/bin/kreadconfig5' \
+      --replace-fail 'kwriteconfig5' '${libsForQt5.kconfig}/bin/kwriteconfig5'
+  '';
+
   meta = {
     description = "Qt-based audio player that looks like Winamp";
     homepage = "https://qmmp.ylsoftware.com/";
