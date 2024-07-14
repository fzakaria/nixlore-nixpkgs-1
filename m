From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ibus-engines.hangul: bulid from git source
Date: Sun, 14 Jul 2024 07:25:57 +0000
Message-ID: <327043.patch.b735b0bee382@nixpkgs.nixlore.dev>
In-Reply-To: <327043@nixpkgs.nixlore.dev>
References: <327043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327043/commits/b735b0bee3820e43f29ba619247a68482e32c497
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-hangul/default.nix             | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-hangul/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-hangul/default.nix
index 8d5f2672a907..61190868992c 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-hangul/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-hangul/default.nix
@@ -1,10 +1,11 @@
 { lib, stdenv
-, fetchurl
+, fetchFromGitHub
 , substituteAll
 , appstream-glib
 , gettext
 , pkg-config
 , wrapGAppsHook3
+, autoreconfHook
 , gtk3
 , ibus
 , libhangul
@@ -15,9 +16,11 @@ stdenv.mkDerivation rec {
   pname = "ibus-hangul";
   version = "1.5.5";
 
-  src = fetchurl {
-    url = "https://github.com/libhangul/ibus-hangul/releases/download/${version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-parIgobNGJYCKYYOPhp3iXinrqpIStms+kgoS4f9w7s=";
+  src = fetchFromGitHub {
+    owner = "libhangul";
+    repo = "ibus-hangul";
+    rev = version;
+    hash = "sha256-x2oOW8eiEuwmdCGUo+r/KcsitfGccSyianwIEaOBS3M=";
   };
 
   patches = [
@@ -32,6 +35,7 @@ stdenv.mkDerivation rec {
     gettext
     pkg-config
     wrapGAppsHook3
+    autoreconfHook
   ];
 
   buildInputs = [
