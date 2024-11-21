From: =?utf-8?q?Paw_M=C3=B8ller?= <pawsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] urh: dont double wrap binary with GApps
Date: Thu, 21 Nov 2024 16:16:16 +0000
Message-ID: <357930.patch.84f68483f853@nixpkgs.nixlore.dev>
In-Reply-To: <357930@nixpkgs.nixlore.dev>
References: <357930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357930/commits/84f68483f853865b1513b6577c9b11a1fc3915f0
X-GitHub-Login: pawsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for previous pull-request #357400. See https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped
---
 pkgs/by-name/ur/urh/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index 195a3c4ec0bd..1531617a2c58 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -25,6 +25,13 @@ python3Packages.buildPythonApplication rec {
     pyqt5 numpy psutil cython pyzmq pyaudio setuptools
   ];
 
+  # dont double wrap
+  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped
+  dontWrapGApps = true;
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   postFixup = ''
     wrapQtApp $out/bin/urh
   '';
