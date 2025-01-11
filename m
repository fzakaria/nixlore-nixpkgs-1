From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] pantheon.switchboard-plug-printers: fix cross build
Date: Sat, 11 Jan 2025 14:11:59 +0000
Message-ID: <372938.patch.a74d1c5c28c4@nixpkgs.nixlore.dev>
In-Reply-To: <372938@nixpkgs.nixlore.dev>
References: <372938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372938/commits/a74d1c5c28c4744a38475260abb2b0c02d1c2d38
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pantheon/apps/switchboard-plugs/printers/default.nix        | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/printers/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/printers/default.nix
index 278cbfbeec12..a3ad381e12cb 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/printers/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/printers/default.nix
@@ -9,6 +9,7 @@
   vala,
   libadwaita,
   libgee,
+  gettext,
   granite7,
   gtk4,
   cups,
@@ -27,6 +28,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    gettext # msgfmt
     meson
     ninja
     pkg-config
