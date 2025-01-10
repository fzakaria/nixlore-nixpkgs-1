From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] indicator-application-gtk2: fix cross build
Date: Fri, 10 Jan 2025 22:09:16 +0000
Message-ID: <372764.patch.c6cdc8b9ec85@nixpkgs.nixlore.dev>
In-Reply-To: <372764@nixpkgs.nixlore.dev>
References: <372764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372764/commits/c6cdc8b9ec854ddd97b495765c631a196d695a8b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/indicator-application/gtk2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/indicator-application/gtk2.nix b/pkgs/development/libraries/indicator-application/gtk2.nix
index d0f5b42cce47..edb686b3a807 100644
--- a/pkgs/development/libraries/indicator-application/gtk2.nix
+++ b/pkgs/development/libraries/indicator-application/gtk2.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     autoconf
+    dbus-glib # dbus-binding-tool
   ];
 
   buildInputs = [
