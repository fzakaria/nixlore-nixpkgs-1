From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.elementary-greeter: Explicitly add gala
Date: Fri, 25 Apr 2025 13:47:14 +0000
Message-ID: <401767.patch.ed850f9a2092@nixpkgs.nixlore.dev>
In-Reply-To: <401767@nixpkgs.nixlore.dev>
References: <401767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401767/commits/ed850f9a2092d68563a1482a2c1d9b98a683c5e0
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for the io.elementary.desktop.background schema, so this
in-theory works without the Pantheon desktop.

Fixes https://github.com/NixOS/nixpkgs/issues/399648.
---
 pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
index c76592c322c6..7297f513c8e6 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
@@ -15,6 +15,7 @@
   granite,
   libgee,
   libhandy,
+  gala,
   gnome-desktop,
   gnome-settings-daemon,
   mutter,
@@ -64,6 +65,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     accountsservice
     elementary-icon-theme
+    gala # for io.elementary.desktop.background
     gnome-desktop
     gnome-settings-daemon
     gdk-pixbuf
