From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ibus-engines.hangul: fix typelib finding
Date: Sun, 14 Jul 2024 07:25:58 +0000
Message-ID: <327043.patch.9f7bd20a997a@nixpkgs.nixlore.dev>
In-Reply-To: <327043@nixpkgs.nixlore.dev>
References: <327043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327043/commits/9f7bd20a997a3bb7311698b82e267b84a843a3a7
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus-engines/ibus-hangul/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-hangul/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-hangul/default.nix
index 61190868992c..c834c6aae5d6 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-hangul/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-hangul/default.nix
@@ -5,6 +5,7 @@
 , gettext
 , pkg-config
 , wrapGAppsHook3
+, gobject-introspection
 , autoreconfHook
 , gtk3
 , ibus
@@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
     gettext
     pkg-config
     wrapGAppsHook3
+    gobject-introspection.setupHook
     autoreconfHook
   ];
 
