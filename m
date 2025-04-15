From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.kivy: fix build
Date: Tue, 15 Apr 2025 21:17:05 +0000
Message-ID: <398989.patch.d8b47d93cb83@nixpkgs.nixlore.dev>
In-Reply-To: <398989@nixpkgs.nixlore.dev>
References: <398989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398989/commits/d8b47d93cb83efeef4eb84d62e46bbe698216405
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kivy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index 83904935fb45..36b5623e4cf9 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -8,6 +8,8 @@
   docutils,
   setuptools,
   kivy-garden,
+  libGL,
+  libX11,
   mtdev,
   SDL2,
   SDL2_image,
@@ -50,6 +52,8 @@ buildPythonPackage rec {
       SDL2_mixer
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libGL
+      libX11
       mtdev
     ]
     ++ lib.optionals withGstreamer (
