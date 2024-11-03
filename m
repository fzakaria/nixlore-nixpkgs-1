From: "Emil Thorsoe" <jekarlson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wf-recorder: fix compile for ffmpeg_7
Date: Sun, 03 Nov 2024 12:54:57 +0000
Message-ID: <353362.patch.7249e6c56141@nixpkgs.nixlore.dev>
In-Reply-To: <353362@nixpkgs.nixlore.dev>
References: <353362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353362/commits/7249e6c5614196b7cbcd81a7b837748df4a9f8b8
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ammen99/wf-recorder/pull/279
---
 pkgs/applications/video/wf-recorder/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/video/wf-recorder/default.nix b/pkgs/applications/video/wf-recorder/default.nix
index b2f848773c8a..5f25b7112d98 100644
--- a/pkgs/applications/video/wf-recorder/default.nix
+++ b/pkgs/applications/video/wf-recorder/default.nix
@@ -14,6 +14,7 @@
   libpulseaudio,
   pipewire,
   mesa, # for libgbm
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -27,6 +28,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-7/fQOkfAw5v3irD5blJOdq88j0VBrPVQQufdt9wsACk=";
   };
 
+  patches = [
+    # compile fixes from upstream, remove when they stop applying
+    (fetchpatch {
+      url = "https://github.com/ammen99/wf-recorder/commit/560bb92d3ddaeb31d7af77d22d01b0050b45bebe.diff";
+      sha256 = "sha256-7jbX5k8dh4dWfolMkZXiERuM72zVrkarsamXnd+1YoI=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
