From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nextcloud29: move to pkgs/by-name
Date: Wed, 05 Jun 2024 09:24:49 +0000
Message-ID: <317397.patch.190515de5e08@nixpkgs.nixlore.dev>
In-Reply-To: <317397@nixpkgs.nixlore.dev>
References: <317397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317397/commits/190515de5e082a5cc98d1ce671269fcd9c595cb7
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud/package.nix | 36 +++++++++++++++++
 pkgs/servers/nextcloud/default.nix    | 58 ---------------------------
 pkgs/top-level/all-packages.nix       | 12 +++++-
 3 files changed, 46 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/ne/nextcloud/package.nix
 delete mode 100644 pkgs/servers/nextcloud/default.nix

diff --git a/pkgs/by-name/ne/nextcloud/package.nix b/pkgs/by-name/ne/nextcloud/package.nix
new file mode 100644
index 000000000000..d1bad5a046f3
--- /dev/null
+++ b/pkgs/by-name/ne/nextcloud/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, nixosTests
+, nextcloud29Packages
+}:
+stdenvNoCC.mkDerivation rec {
+  pname = "nextcloud";
+  version = "29.0.3";
+
+  src = fetchurl {
+    url = "https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2";
+    hash = "sha256-pZludkwSCSf4hE2PWyjHNrji8ygLEgvhOivXcxzbf9Q=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/
+    cp -R . $out/
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests = nixosTests.nextcloud;
+    packages = nextcloud29Packages;
+  };
+
+  meta = with lib; {
+    changelog = "https://nextcloud.com/changelog/#${lib.replaceStrings [ "." ] [ "-" ] version}";
+    description = "Sharing solution for files, calendars, contacts and more";
+    homepage = "https://nextcloud.com";
+    maintainers = with maintainers; [ schneefux bachp globin ma27 ];
+    license = licenses.agpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
deleted file mode 100644
index 54de74a4c749..000000000000
--- a/pkgs/servers/nextcloud/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ lib, stdenvNoCC, fetchurl, nixosTests
-, nextcloud28Packages
-, nextcloud29Packages
-}:
-
-let
-  generic = {
-    version, hash
-  , eol ? false, extraVulnerabilities ? []
-  , packages
-  }: stdenvNoCC.mkDerivation rec {
-    pname = "nextcloud";
-    inherit version;
-
-    src = fetchurl {
-      url = "https://download.nextcloud.com/server/releases/${pname}-${version}.tar.bz2";
-      inherit hash;
-    };
-
-    passthru = {
-      tests = nixosTests.nextcloud;
-      inherit packages;
-    };
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/
-      cp -R . $out/
-      runHook postInstall
-    '';
-
-    meta = with lib; {
-      changelog = "https://nextcloud.com/changelog/#${lib.replaceStrings [ "." ] [ "-" ] version}";
-      description = "Sharing solution for files, calendars, contacts and more";
-      homepage = "https://nextcloud.com";
-      maintainers = with maintainers; [ schneefux bachp globin ma27 ];
-      license = licenses.agpl3Plus;
-      platforms = platforms.linux;
-      knownVulnerabilities = extraVulnerabilities
-        ++ (optional eol "Nextcloud version ${version} is EOL");
-    };
-  };
-in {
-  nextcloud28 = generic {
-    version = "28.0.7";
-    hash = "sha256-WOh1S4Ip/UTr1ykmQlaRlbi2R4xArBCaoIbIa1yrp9k=";
-    packages = nextcloud28Packages;
-  };
-
-  nextcloud29 = generic {
-    version = "29.0.3";
-    hash = "sha256-pZludkwSCSf4hE2PWyjHNrji8ygLEgvhOivXcxzbf9Q=";
-    packages = nextcloud29Packages;
-  };
-
-  # tip: get the sha with:
-  # curl 'https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2.sha256'
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 265e588aaace..244c73f7eb95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10825,8 +10825,16 @@ with pkgs;
 
   grocy = callPackage ../servers/grocy { };
 
-  inherit (callPackages ../servers/nextcloud {})
-    nextcloud28 nextcloud29;
+  nextcloud29 = nextcloud;
+  nextcloud28 = nextcloud.overrideAttrs rec {
+    pname = "nextcloud";
+    version = "28.0.6";
+    src = fetchurl {
+      url = "https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2";
+      hash = "sha256-3w0zhLRHy6HhKPIggPZ4BSH4aBab6r7o6g0VW/nGa48=";
+    };
+    passthru.packages = nextcloud28Packages;
+  };
 
   nextcloud28Packages = callPackage ../servers/nextcloud/packages {
     apps = lib.importJSON ../servers/nextcloud/packages/28.json;
