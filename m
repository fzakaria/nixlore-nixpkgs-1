From: "Carl Hjerpe" <git@hjerpe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] postgresql: citus self registers shared_preload_libraries
Date: Tue, 13 Aug 2024 11:39:03 +0000
Message-ID: <334365.patch.5f80428dcbe5@nixpkgs.nixlore.dev>
In-Reply-To: <334365@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365/commits/5f80428dcbe5f1472a3600c042347f4d16d7ada2
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/citus.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index 28d6139f0a50..9805cc961db7 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -37,6 +37,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru = {
+    shared_preload_library = "citus";
+  };
+
   meta = with lib; {
     # "Our soft policy for Postgres version compatibility is to support Citus'
     # latest release with Postgres' 3 latest releases."
