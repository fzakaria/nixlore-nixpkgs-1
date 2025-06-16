From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] natron: use python312
Date: Mon, 16 Jun 2025 20:23:34 +0000
Message-ID: <417345.patch.bf1a8fc6b49c@nixpkgs.nixlore.dev>
In-Reply-To: <417345@nixpkgs.nixlore.dev>
References: <417345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417345/commits/bf1a8fc6b49c0aa49664b07a5e2d003c15d00c2a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shiboken2 is broken on Python 3.13.
---
 pkgs/applications/video/natron/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
index 57175d62e0e7..d00356168ce5 100644
--- a/pkgs/applications/video/natron/default.nix
+++ b/pkgs/applications/video/natron/default.nix
@@ -13,7 +13,7 @@
   extra-cmake-modules,
   glog,
   libXdmcp,
-  python3,
+  python312,
   wayland,
 }:
 
@@ -26,6 +26,7 @@ let
     rev = "Natron-v${minorVersion}";
     hash = "sha256-TD7Uge9kKbFxOmOCn+TSQovnKTmFS3uERTu5lmZFHbc=";
   };
+  python3 = python312;
 in
 stdenv.mkDerivation {
   inherit version;
