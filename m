From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] smuxi: ensure makeWrapper is restricted to nativeBuildInputs
Date: Fri, 12 Jul 2024 19:30:49 +0000
Message-ID: <326636.patch.8717efac2c76@nixpkgs.nixlore.dev>
In-Reply-To: <326636@nixpkgs.nixlore.dev>
References: <326636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326636/commits/8717efac2c76a1fcc7b45ed6ba0eed4a3865e45a
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smuxi/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sm/smuxi/package.nix b/pkgs/by-name/sm/smuxi/package.nix
index e8a743be45ad..40ae39deee0f 100644
--- a/pkgs/by-name/sm/smuxi/package.nix
+++ b/pkgs/by-name/sm/smuxi/package.nix
@@ -30,11 +30,10 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config makeWrapper ];
   buildInputs = [ autoconf automake itstool intltool gettext
     mono
-    stfl
-    makeWrapper ] ++ lib.optionals (guiSupport) [
+    stfl ] ++ lib.optionals (guiSupport) [
       gtk-sharp-2_0
       # loaded at runtime by GTK#
       gdk-pixbuf pango
