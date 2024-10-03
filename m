From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mbtileserver: migrate to by-name
Date: Thu, 03 Oct 2024 03:10:32 +0000
Message-ID: <346050.patch.61f49a4b5652@nixpkgs.nixlore.dev>
In-Reply-To: <346050@nixpkgs.nixlore.dev>
References: <346050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346050/commits/61f49a4b5652ccdd15fb3f14d33eb472f3e88ade
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbtileserver/package.nix      | 24 +++++++++++++++++++
 .../geospatial/mbtileserver/default.nix       | 24 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 24 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/mb/mbtileserver/package.nix
 delete mode 100644 pkgs/servers/geospatial/mbtileserver/default.nix

diff --git a/pkgs/by-name/mb/mbtileserver/package.nix b/pkgs/by-name/mb/mbtileserver/package.nix
new file mode 100644
index 000000000000..6c1b248a4af8
--- /dev/null
+++ b/pkgs/by-name/mb/mbtileserver/package.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "mbtileserver";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "consbio";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-RLaAhc24zdCFvpSN2LZXNyS1ygg9zCi4jEj8owdreWU=";
+  };
+
+  vendorHash = "sha256-yn7LcR/DvHDSRicUnWLrFZKqZti+YQoLSk3mZkDIj10=";
+
+  meta = with lib; {
+    description = "Simple Go-based server for map tiles stored in mbtiles format";
+    mainProgram = "mbtileserver";
+    homepage = "https://github.com/consbio/mbtileserver";
+    changelog = "https://github.com/consbio/mbtileserver/blob/v${version}/CHANGELOG.md";
+    license = licenses.isc;
+    maintainers = teams.geospatial.members;
+  };
+}
diff --git a/pkgs/servers/geospatial/mbtileserver/default.nix b/pkgs/servers/geospatial/mbtileserver/default.nix
deleted file mode 100644
index 6c1b248a4af8..000000000000
--- a/pkgs/servers/geospatial/mbtileserver/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "mbtileserver";
-  version = "0.11.0";
-
-  src = fetchFromGitHub {
-    owner = "consbio";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-RLaAhc24zdCFvpSN2LZXNyS1ygg9zCi4jEj8owdreWU=";
-  };
-
-  vendorHash = "sha256-yn7LcR/DvHDSRicUnWLrFZKqZti+YQoLSk3mZkDIj10=";
-
-  meta = with lib; {
-    description = "Simple Go-based server for map tiles stored in mbtiles format";
-    mainProgram = "mbtileserver";
-    homepage = "https://github.com/consbio/mbtileserver";
-    changelog = "https://github.com/consbio/mbtileserver/blob/v${version}/CHANGELOG.md";
-    license = licenses.isc;
-    maintainers = teams.geospatial.members;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 119a484eaadb..e5dd183fd369 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25548,8 +25548,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
 
-  mbtileserver = callPackage ../servers/geospatial/mbtileserver { };
-
   pg_featureserv = callPackage ../servers/geospatial/pg_featureserv { };
 
   pg_tileserv = callPackage ../servers/geospatial/pg_tileserv { };
