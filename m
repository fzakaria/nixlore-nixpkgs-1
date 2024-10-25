From: "Emil Thorsoe" <jekarlson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k3b: fix compile for ffmpeg_6
Date: Fri, 25 Oct 2024 05:51:08 +0000
Message-ID: <351083.patch.55f23a3f7a2f@nixpkgs.nixlore.dev>
In-Reply-To: <351083@nixpkgs.nixlore.dev>
References: <351083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351083/commits/55f23a3f7a2fe5c4e95db7346eeaef31317143e2
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mail-archive.com/kde-bugs-dist@kde.org/msg914170.html
---
 pkgs/applications/kde/k3b.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/kde/k3b.nix b/pkgs/applications/kde/k3b.nix
index ba103101ab1a..da6924ba0d1a 100644
--- a/pkgs/applications/kde/k3b.nix
+++ b/pkgs/applications/kde/k3b.nix
@@ -35,6 +35,7 @@
   sox,
   transcode,
   kinit,
+  fetchpatch,
 }:
 
 mkDerivation {
@@ -47,6 +48,17 @@ mkDerivation {
     maintainers = with maintainers; [ sander ];
     platforms = platforms.linux;
   };
+  patches = [
+    # compile fixes from upstream, remove when they stop applying
+    (fetchpatch {
+      url = "https://github.com/KDE/k3b/commit/712ef4adc992fd848dfd769f346f87216029c285.diff";
+      sha256 = "sha256-wtLbd6WrytMrF4elPmR7auC7j+id0Ioom6TDQORkI/A=";
+    })
+    (fetchpatch {
+      url = "https://github.com/KDE/k3b/commit/071535a79c3d2b074163cbb0881117a995ed17cd.diff";
+      sha256 = "sha256-L7ZkIu8c/ns2KrvFD4icvUX5ibHcarPZxp3NRsvMowY=";
+    })
+  ];
   nativeBuildInputs = [
     extra-cmake-modules
     kdoctools
