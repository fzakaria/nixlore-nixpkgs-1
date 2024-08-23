From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nltk-data: 5db857e -> cfe8291, cleanup
Date: Fri, 23 Aug 2024 15:11:24 +0000
Message-ID: <336797.patch.21df4b072b94@nixpkgs.nixlore.dev>
In-Reply-To: <336797@nixpkgs.nixlore.dev>
References: <336797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336797/commits/21df4b072b94b676c7d35e5f24af444a18d68a8f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/nltk-data/default.nix | 66 +++++++++++++++++++++++++++
 pkgs/tools/text/nltk_data/default.nix | 61 -------------------------
 pkgs/top-level/all-packages.nix       |  2 +-
 3 files changed, 67 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/tools/text/nltk-data/default.nix
 delete mode 100644 pkgs/tools/text/nltk_data/default.nix

diff --git a/pkgs/tools/text/nltk-data/default.nix b/pkgs/tools/text/nltk-data/default.nix
new file mode 100644
index 000000000000..a8179541c5b8
--- /dev/null
+++ b/pkgs/tools/text/nltk-data/default.nix
@@ -0,0 +1,66 @@
+{ lib, newScope, fetchFromGitHub, unzip, stdenvNoCC }:
+let
+  base = {
+    version = "0-unstable-2024-07-29";
+    nativeBuildInputs = [ unzip ];
+    dontBuild = true;
+    meta = with lib; {
+      description = "NLTK Data";
+      homepage = "https://github.com/nltk/nltk_data";
+      license = licenses.asl20;
+      platforms = platforms.all;
+      maintainers = with maintainers; [ happysalada ];
+    };
+  };
+  makeNltkDataPackage = {pname, location, hash}:
+    let
+      src = fetchFromGitHub {
+        owner = "nltk";
+        repo = "nltk_data";
+        rev = "cfe82914f3c2d24363687f1db3b05e8b9f687e2b";
+        inherit hash;
+        sparseCheckout = [ "packages/${location}/${pname}.zip" ];
+      };
+    in
+    stdenvNoCC.mkDerivation (base // {
+      inherit pname src;
+      inherit (base) version;
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        unzip ${src}/packages/${location}/${pname}.zip
+        mkdir -p $out/${location}
+        cp -R ${pname}/ $out/${location}
+
+        runHook postInstall
+      '';
+    });
+in
+lib.makeScope newScope (self: {
+  punkt = makeNltkDataPackage {
+    pname = "punkt";
+    location = "tokenizers";
+    hash = "sha256-OzMkruoYbFKqzuimOXIpE5lhHz8tmSqOFoLT+fjdTVg=";
+  };
+  punkt_tab = makeNltkDataPackage {
+    pname = "punkt_tab";
+    location = "tokenizers";
+    hash = "sha256-OzMkruoYbFKqzuimOXIpE5lhHz8tmSqOFoLT+fjdTVg=";
+  };
+  averaged_perceptron_tagger = makeNltkDataPackage {
+    pname = "averaged_perceptron_tagger";
+    location = "taggers";
+    hash = "sha256-tl3Cn2okhBkUtTXvAmFRx72Brez6iTGRdmFTwFmpk3M=";
+  };
+  snowball_data = makeNltkDataPackage {
+    pname = "snowball_data";
+    location = "stemmers";
+    hash = "sha256-mNefwOPVJGz9kXV3LV4DuV7FJpNir/Nwg4ujd0CogEk=";
+  };
+  stopwords = makeNltkDataPackage {
+    pname = "stopwords";
+    location = "corpora";
+    hash = "sha256-8lMjW5YI8h6dHJ/83HVY2OYGDyKPpgkUAKPISiAKqqk=";
+  };
+})
diff --git a/pkgs/tools/text/nltk_data/default.nix b/pkgs/tools/text/nltk_data/default.nix
deleted file mode 100644
index 6445dd8c06e2..000000000000
--- a/pkgs/tools/text/nltk_data/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib, newScope, fetchFromGitHub, unzip, stdenvNoCC }:
-let
-  base = {
-    version = "unstable-2023-02-02";
-    nativeBuildInputs = [ unzip ];
-    dontBuild = true;
-    meta = with lib; {
-      description = "NLTK Data";
-      homepage = "https://github.com/nltk/nltk_data";
-      license = licenses.asl20;
-      platforms = platforms.all;
-      maintainers = with maintainers; [ happysalada ];
-    };
-  };
-  makeNltkDataPackage = {pname, location, hash}:
-    let
-      src = fetchFromGitHub {
-        owner = "nltk";
-        repo = "nltk_data";
-        rev = "5db857e6f7df11eabb5e5665836db9ec8df07e28";
-        inherit hash;
-        sparseCheckout = [ "packages/${location}/${pname}.zip" ];
-      };
-    in
-    stdenvNoCC.mkDerivation (base // {
-      inherit pname src;
-      version = base.version;
-      installPhase = ''
-        runHook preInstall
-
-        mkdir -p $out
-        unzip ${src}/packages/${location}/${pname}.zip
-        mkdir -p $out/${location}
-        cp -R ${pname}/ $out/${location}
-
-        runHook postInstall
-      '';
-    });
-in
-lib.makeScope newScope (self: {
-  punkt = makeNltkDataPackage ({
-    pname = "punkt";
-    location = "tokenizers";
-    hash = "sha256-rMkgn3xzmSJNv8//kqbPF2Xq3Gf16lgA1Wx8FPYbaQo=";
-  });
-  averaged_perceptron_tagger = makeNltkDataPackage ({
-    pname = "averaged_perceptron_tagger";
-    location = "taggers";
-    hash = "sha256-ilTs4HWPUoHxQb4kWEy3wJ6QsE/98+EQya44gtV2inw=";
-  });
-  snowball_data = makeNltkDataPackage ({
-    pname = "snowball_data";
-    location = "stemmers";
-    hash = "sha256-Y6LERPtaRbCtWmJCvMAd2xH02xdrevZBFNYvP9N4+3s=";
-  });
-  stopwords = makeNltkDataPackage ({
-    pname = "stopwords";
-    location = "corpora";
-    hash = "sha256-Rj1jnt6IDEmBbSIHHueyEvPmdE4EZ6/bJ3qehniebbk=";
-  });
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19d719ec1825..81cf3eacae72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5793,7 +5793,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  nltk-data = callPackage ../tools/text/nltk_data { };
+  nltk-data = callPackage ../tools/text/nltk-data { };
 
   seaborn-data = callPackage ../tools/misc/seaborn-data { };
 
