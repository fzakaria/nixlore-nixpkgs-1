From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gcompris: add extra-cmake-modules
Date: Thu, 01 May 2025 03:11:27 +0000
Message-ID: <403206.patch.be8e123520bf@nixpkgs.nixlore.dev>
In-Reply-To: <403206@nixpkgs.nixlore.dev>
References: <403206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403206/commits/be8e123520bf74c2dfb20b44112633aa87542577
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was removed in #401292, and since then the shortcut disappeared
from the launcher, because `share/applications/org.kde.gcompris.desktop`
installation is conditioned to ECM:
https://invent.kde.org/education/gcompris/-/blob/master/CMakeLists.txt?ref_type=heads#L142
---
 pkgs/games/gcompris/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/gcompris/default.nix b/pkgs/games/gcompris/default.nix
index 3d533b702114..60d87033272f 100644
--- a/pkgs/games/gcompris/default.nix
+++ b/pkgs/games/gcompris/default.nix
@@ -15,6 +15,7 @@
   qtmultimedia,
   qtsensors,
   qttools,
+  extra-cmake-modules,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    extra-cmake-modules
     gettext
     ninja
     qttools
