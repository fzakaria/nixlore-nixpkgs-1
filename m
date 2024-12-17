From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-online-accounts: fix cross compilation
Date: Tue, 17 Dec 2024 08:20:45 +0000
Message-ID: <365814.patch.f569fef53103@nixpkgs.nixlore.dev>
In-Reply-To: <365814@nixpkgs.nixlore.dev>
References: <365814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365814/commits/f569fef5310323738400f62f211b79a8340990ac
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-online-accounts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-online-accounts/package.nix b/pkgs/by-name/gn/gnome-online-accounts/package.nix
index 49c2042498dd..a13c1e0a549b 100644
--- a/pkgs/by-name/gn/gnome-online-accounts/package.nix
+++ b/pkgs/by-name/gn/gnome-online-accounts/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    dbus # used for checks and pkg-config to install dbus service/s
     docbook-xsl-nons # for goa-daemon.xml
     gettext
     gi-docgen
@@ -73,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
+      dbus
       gcr_4
       glib
       glib-networking
