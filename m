From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] ocamlPackages.caqti: fix build failure on aarch64-darwin
Date: Sat, 07 Jun 2025 04:31:23 +0000
Message-ID: <414639.patch.d78c6efeb754@nixpkgs.nixlore.dev>
In-Reply-To: <414639@nixpkgs.nixlore.dev>
References: <414639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414639/commits/d78c6efeb7540974ef798d1cfd11bd869f5ecb06
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/caqti/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/caqti/default.nix b/pkgs/development/ocaml-modules/caqti/default.nix
index 5e04b4258bbe..a1a716451f9d 100644
--- a/pkgs/development/ocaml-modules/caqti/default.nix
+++ b/pkgs/development/ocaml-modules/caqti/default.nix
@@ -12,6 +12,8 @@
   mtime,
   ptime,
   uri,
+  stdenv,
+  darwin,
 }:
 
 buildDunePackage rec {
@@ -38,6 +40,8 @@ buildDunePackage rec {
     uri
   ];
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ];
+
   # Checks depend on caqti-driver-sqlite3 (circural dependency)
   doCheck = false;
 
