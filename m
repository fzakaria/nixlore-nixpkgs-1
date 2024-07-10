From: "S. Nordin Abouzahra" <NordinAbouzahra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-flutter: explicitly use fuse3
Date: Wed, 10 Jul 2024 16:04:35 +0000
Message-ID: <326144.patch.9ffe9cf7b71e@nixpkgs.nixlore.dev>
In-Reply-To: <326144@nixpkgs.nixlore.dev>
References: <326144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326144/commits/9ffe9cf7b71ea45068a4b27ea0b36db2fc516d45
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rustdesk-flutter` supports `fuse3` so there is no reason to rely on the older
`fuse2`. This allows the package to be used on systems which have a filesystem
that is not supported by the older `fuse2`.

Note, `fuse` currently defaults to `fuse2`.

(cherry picked from commit b56eed9fc496164b02b201190d21ea14bdb97196)
---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 6dedaf3acf86..89d4ce79ee5d 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -5,7 +5,7 @@
 , fetchFromGitHub
 , flutter316
 , gst_all_1
-, fuse
+, fuse3
 , libXtst
 , libaom
 , libopus
@@ -127,7 +127,7 @@ in flutter316.buildFlutterApplication rec {
   ];
 
   buildInputs = [
-    fuse
+    fuse3
     gst_all_1.gst-plugins-base
     gst_all_1.gstreamer
     libXtst
