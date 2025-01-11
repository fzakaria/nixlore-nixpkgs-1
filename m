From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] pantheon.switchboard-plug-keyboard: fix cross build
Date: Sat, 11 Jan 2025 14:11:56 +0000
Message-ID: <372938.patch.3a188a28669b@nixpkgs.nixlore.dev>
In-Reply-To: <372938@nixpkgs.nixlore.dev>
References: <372938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372938/commits/3a188a28669b26d982043e7bdc280c35cadb5987
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pantheon/apps/switchboard-plugs/keyboard/default.nix        | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/default.nix
index e30a7faf726c..36fc465a300c 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/default.nix
@@ -9,6 +9,7 @@
 , vala
 , libadwaita
 , libgee
+, gettext
 , gnome-settings-daemon
 , granite7
 , gsettings-desktop-schemas
@@ -44,6 +45,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    gettext # msgfmt
     libxml2
     meson
     ninja
