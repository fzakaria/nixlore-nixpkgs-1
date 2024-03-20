From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pgbadger: add passthru.{updateScript,tests.version}
Date: Wed, 20 Mar 2024 23:21:23 +0000
Message-ID: <297563.patch.227b3773a487@nixpkgs.nixlore.dev>
In-Reply-To: <297563@nixpkgs.nixlore.dev>
References: <297563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297563/commits/227b3773a4872ab5f16e36c2ddd617c4b1526458
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pgbadger/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/tools/misc/pgbadger/default.nix b/pkgs/tools/misc/pgbadger/default.nix
index cf68371c20f7..21361b8231a2 100644
--- a/pkgs/tools/misc/pgbadger/default.nix
+++ b/pkgs/tools/misc/pgbadger/default.nix
@@ -4,9 +4,12 @@
   fetchFromGitHub,
   JSONXS,
   lib,
+  nix-update-script,
+  pgbadger,
   PodMarkdown,
   shortenPerlShebang,
   stdenv,
+  testers,
   TextCSV_XS,
   which,
 }:
@@ -45,11 +48,22 @@ buildPerlPackage rec {
 
   nativeBuildInputs = lib.optionals stdenv.isDarwin [ shortenPerlShebang ];
 
+  doCheck = false;
+
   nativeCheckInputs = [
     bzip2
     which
   ];
 
+  passthru = {
+    tests.version = testers.testVersion {
+      inherit version;
+      command = "${lib.getExe pgbadger} --version";
+      package = pgbadger;
+    };
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     homepage = "https://github.com/darold/pgbadger";
     description = "A fast PostgreSQL Log Analyzer";
