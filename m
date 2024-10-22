From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jalv: move to pkgs/by-name
Date: Tue, 22 Oct 2024 12:06:20 +0000
Message-ID: <350472.patch.30d7a3f7b662@nixpkgs.nixlore.dev>
In-Reply-To: <350472@nixpkgs.nixlore.dev>
References: <350472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350472/commits/30d7a3f7b6627c684f0af3846a31118b644815c5
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/jalv/default.nix | 25 ------------------------
 pkgs/by-name/ja/jalv/package.nix         | 25 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/applications/audio/jalv/default.nix
 create mode 100644 pkgs/by-name/ja/jalv/package.nix

diff --git a/pkgs/applications/audio/jalv/default.nix b/pkgs/applications/audio/jalv/default.nix
deleted file mode 100644
index b17460e4e2e7..000000000000
--- a/pkgs/applications/audio/jalv/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, fetchurl, gtk2, libjack2, lilv, lv2, pkg-config, python3
-, serd, sord , sratom, suil, wafHook }:
-
-stdenv.mkDerivation  rec {
-  pname = "jalv";
-  version = "1.6.6";
-
-  src = fetchurl {
-    url = "https://download.drobilla.net/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-ktFBeBtmQ3MgfDQ868XpuM7UYfryb9zLld8AB7BjnhY=";
-  };
-
-  nativeBuildInputs = [ pkg-config wafHook ];
-  buildInputs = [
-    gtk2 libjack2 lilv lv2 python3 serd sord sratom suil
-  ];
-
-  meta = with lib; {
-    description = "Simple but fully featured LV2 host for Jack";
-    homepage = "http://drobilla.net/software/jalv";
-    license = licenses.isc;
-    maintainers = [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ja/jalv/package.nix b/pkgs/by-name/ja/jalv/package.nix
new file mode 100644
index 000000000000..b17460e4e2e7
--- /dev/null
+++ b/pkgs/by-name/ja/jalv/package.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchurl, gtk2, libjack2, lilv, lv2, pkg-config, python3
+, serd, sord , sratom, suil, wafHook }:
+
+stdenv.mkDerivation  rec {
+  pname = "jalv";
+  version = "1.6.6";
+
+  src = fetchurl {
+    url = "https://download.drobilla.net/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-ktFBeBtmQ3MgfDQ868XpuM7UYfryb9zLld8AB7BjnhY=";
+  };
+
+  nativeBuildInputs = [ pkg-config wafHook ];
+  buildInputs = [
+    gtk2 libjack2 lilv lv2 python3 serd sord sratom suil
+  ];
+
+  meta = with lib; {
+    description = "Simple but fully featured LV2 host for Jack";
+    homepage = "http://drobilla.net/software/jalv";
+    license = licenses.isc;
+    maintainers = [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 982de17fe824..3227959181d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30229,8 +30229,6 @@ with pkgs;
 
   jaeles = callPackage ../tools/security/jaeles { };
 
-  jalv = callPackage ../applications/audio/jalv { };
-
   jameica = callPackage ../applications/office/jameica {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
