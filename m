From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ddccontrol: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:19:04 +0000
Message-ID: <601097.patch.4cfcb99f5d2c@nixpkgs.nixlore.dev>
In-Reply-To: <601097@nixpkgs.nixlore.dev>
References: <601097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601097/commits/4cfcb99f5d2c60a315b757afb664469a46412d82
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddccontrol/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/dd/ddccontrol/package.nix b/pkgs/by-name/dd/ddccontrol/package.nix
index cce22176d7a7..b8c905431798 100644
--- a/pkgs/by-name/dd/ddccontrol/package.nix
+++ b/pkgs/by-name/dd/ddccontrol/package.nix
@@ -5,6 +5,7 @@
 
   # nativeBuildInputs
   autoreconfHook,
+  glib,
   intltool,
   pkg-config,
   rustPlatform,
@@ -34,8 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-eLRK1fNl/vCs7pR78BglN87/axh8G/gYvZv0dQzzy8c=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
+    glib # gdbus-codegen
+    gtk3 # gtk-update-icon-cache
     intltool
     pkg-config
     rustPlatform.cargoSetupHook
