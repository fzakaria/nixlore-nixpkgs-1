From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] tridactyl-native: build with lockfile
Date: Mon, 20 Nov 2023 10:30:17 +0000
Message-ID: <268685.patch.9675860f895f@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685/commits/9675860f895f8719090f91b25b50d1d09ae9c53f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tridactyl-native/lock.json    | 16 ++++++++++
 pkgs/by-name/tr/tridactyl-native/package.nix  | 30 +++++++++++++++++++
 .../networking/tridactyl-native/default.nix   | 29 ------------------
 pkgs/top-level/all-packages.nix               |  2 --
 4 files changed, 46 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/tr/tridactyl-native/lock.json
 create mode 100644 pkgs/by-name/tr/tridactyl-native/package.nix
 delete mode 100644 pkgs/tools/networking/tridactyl-native/default.nix

diff --git a/pkgs/by-name/tr/tridactyl-native/lock.json b/pkgs/by-name/tr/tridactyl-native/lock.json
new file mode 100644
index 000000000000..ca4a960bee71
--- /dev/null
+++ b/pkgs/by-name/tr/tridactyl-native/lock.json
@@ -0,0 +1,16 @@
+{
+  "depends": [
+    {
+      "method": "fetchzip",
+      "packages": [
+        "tempfile"
+      ],
+      "path": "/nix/store/d0x874ngf02b8fk1xralnvmij7xh0kjc-source",
+      "ref": "0.1.7",
+      "rev": "26e0239441755e5edcfd170e9aa566bb9c9eb6f3",
+      "sha256": "10d1g09q6p554pwr6a3b6ajnwqbphz3a4cwkfa05jbviflfyzjyk",
+      "srcDir": "",
+      "url": "https://github.com/OpenSystemsLab/tempfile.nim/archive/26e0239441755e5edcfd170e9aa566bb9c9eb6f3.tar.gz"
+    }
+  ]
+}
diff --git a/pkgs/by-name/tr/tridactyl-native/package.nix b/pkgs/by-name/tr/tridactyl-native/package.nix
new file mode 100644
index 000000000000..af5cbe191126
--- /dev/null
+++ b/pkgs/by-name/tr/tridactyl-native/package.nix
@@ -0,0 +1,30 @@
+{ lib, buildNimPackage, fetchFromGitHub }:
+
+buildNimPackage {
+  pname = "tridactyl-native";
+  version = "0.3.7";
+
+  src = fetchFromGitHub {
+    owner = "tridactyl";
+    repo = "native_messenger";
+    rev = "62f19dba573b924703829847feb1bfee68885514";
+    sha256 = "sha256-YGDVcfFcI9cRCCZ4BrO5xTuI9mrGq1lfbEITB7o3vQQ=";
+  };
+
+  lockFile = ./lock.json;
+
+  installPhase = ''
+    mkdir -p "$out/lib/mozilla/native-messaging-hosts"
+    sed -i -e "s|REPLACE_ME_WITH_SED|$out/bin/native_main|" "tridactyl.json"
+    cp tridactyl.json "$out/lib/mozilla/native-messaging-hosts/"
+  '';
+
+  meta = with lib; {
+    description =
+      "Native messenger for Tridactyl, a vim-like Firefox webextension";
+    homepage = "https://github.com/tridactyl/native_messenger";
+    license = licenses.bsd2;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ timokau dit7ya ];
+  };
+}
diff --git a/pkgs/tools/networking/tridactyl-native/default.nix b/pkgs/tools/networking/tridactyl-native/default.nix
deleted file mode 100644
index 91043caa4354..000000000000
--- a/pkgs/tools/networking/tridactyl-native/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, nimPackages, fetchFromGitHub }:
-
-nimPackages.buildNimPackage rec {
-  pname = "tridactyl-native";
-  version = "0.3.7";
-
-  src = fetchFromGitHub {
-    owner = "tridactyl";
-    repo = "native_messenger";
-    rev = "62f19dba573b924703829847feb1bfee68885514";
-    sha256 = "sha256-YGDVcfFcI9cRCCZ4BrO5xTuI9mrGq1lfbEITB7o3vQQ=";
-  };
-  buildInputs = with nimPackages; [ tempfile ];
-
-  installPhase = ''
-    mkdir -p "$out/lib/mozilla/native-messaging-hosts"
-    sed -i -e "s|REPLACE_ME_WITH_SED|$out/bin/native_main|" "tridactyl.json"
-    cp tridactyl.json "$out/lib/mozilla/native-messaging-hosts/"
-  '';
-
-  meta = with lib; {
-    description =
-      "Native messenger for Tridactyl, a vim-like Firefox webextension";
-    homepage = "https://github.com/tridactyl/native_messenger";
-    license = licenses.bsd2;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ timokau dit7ya ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d3811f3b513..873822218f43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7832,8 +7832,6 @@ with pkgs;
 
   tracy = callPackage ../development/tools/tracy { };
 
-  tridactyl-native = callPackage ../tools/networking/tridactyl-native { };
-
   trivy = callPackage ../tools/admin/trivy { };
 
   trompeloeil = callPackage ../development/libraries/trompeloeil { };
