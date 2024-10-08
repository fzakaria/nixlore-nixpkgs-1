From: =?utf-8?b?R2VvZmZyZXkg4oCcRnJvZ2V5ZeKAnSBQcmV1ZCdob21tZQ==?= <geoffrey@frogeye.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unixODBCDrivers.mdb: init as mdbtools alias
Date: Tue, 08 Oct 2024 20:57:26 +0000
Message-ID: <347347.patch.e29cbd5af97c@nixpkgs.nixlore.dev>
In-Reply-To: <347347@nixpkgs.nixlore.dev>
References: <347347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347347/commits/e29cbd5af97c2fa6fd04651f9a8330ba2f586808
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbtools/package.nix                   | 5 +++++
 pkgs/development/libraries/unixODBCDrivers/default.nix | 6 ++++++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/by-name/md/mdbtools/package.nix b/pkgs/by-name/md/mdbtools/package.nix
index f2be204dd381..73e6be7beb04 100644
--- a/pkgs/by-name/md/mdbtools/package.nix
+++ b/pkgs/by-name/md/mdbtools/package.nix
@@ -53,6 +53,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru = lib.optionalAttrs withUnixODBC {
+    fancyName = "MDBTools";
+    driver = "lib/odbc/libmdbodbc.so";
+  };
+
   meta = with lib; {
     description = ".mdb (MS Access) format tools";
     license = with licenses; [
diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index 38d0d8ff4f7f..1d1143b46edc 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -17,6 +17,7 @@
   fixDarwinDylibNames,
   fetchFromGitHub,
   psqlodbc,
+  mdbtools,
 }:
 
 # Each of these ODBC drivers can be configured in your odbcinst.ini file using
@@ -376,4 +377,9 @@
       maintainers = with maintainers; [ sir4ur0n ];
     };
   };
+
+  mdb = mdbtools.override {
+    withUnixODBC = true;
+    withLibiodbc = false;
+  };
 }
