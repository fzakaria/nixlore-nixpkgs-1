From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite3: apply patch for CVE-2025-29087/CVE-2025-29087
Date: Sat, 14 Jun 2025 23:14:04 +0000
Message-ID: <416819.patch.58982ec414df@nixpkgs.nixlore.dev>
In-Reply-To: <416819@nixpkgs.nixlore.dev>
References: <416819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416819/commits/58982ec414df742d00f1d485cf76ad21cca757ed
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Equivalent to #413983 that went on 24.11.
Applying only the patch seemed the safe play given the build
system changes that went in #398702.
---
 .../sqlite/CVE-2025-3277_CVE-2025-29087.patch         | 11 +++++++++++
 pkgs/development/libraries/sqlite/default.nix         |  3 +++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/libraries/sqlite/CVE-2025-3277_CVE-2025-29087.patch

diff --git a/pkgs/development/libraries/sqlite/CVE-2025-3277_CVE-2025-29087.patch b/pkgs/development/libraries/sqlite/CVE-2025-3277_CVE-2025-29087.patch
new file mode 100644
index 000000000000..9c09a494000e
--- /dev/null
+++ b/pkgs/development/libraries/sqlite/CVE-2025-3277_CVE-2025-29087.patch
@@ -0,0 +1,11 @@
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -1570,7 +1570,7 @@ static void concatFuncCore(
+   for(i=0; i<argc; i++){
+     n += sqlite3_value_bytes(argv[i]);
+   }
+-  n += (argc-1)*nSep;
++  n += (argc-1)*(i64)nSep;
+   z = sqlite3_malloc64(n+1);
+   if( z==0 ){
+     sqlite3_result_error_nomem(context);
diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 4722376372e5..830f43fd1711 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -50,6 +50,9 @@ stdenv.mkDerivation rec {
     # https://sqlite.org/src/info/d7c07581
     # TODO: Remove in 3.49.0
     ./3.48.0-fk-conflict-handling.patch
+
+    # https://sqlite.org/src/info/2025-02-16T10:57z
+    ./CVE-2025-3277_CVE-2025-29087.patch
   ];
 
   outputs = [
