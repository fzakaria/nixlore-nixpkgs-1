From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sqlite: add CVE-2025-29087 patch
Date: Fri, 06 Jun 2025 14:43:03 +0000
Message-ID: <414533.patch.2a9e62e8516d@nixpkgs.nixlore.dev>
In-Reply-To: <414533@nixpkgs.nixlore.dev>
References: <414533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414533/commits/2a9e62e8516d381927baf8e197e11512276e646a
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/sqlite/CVE-2025-29087.patch | 11 +++++++++++
 pkgs/development/libraries/sqlite/default.nix         |  2 ++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/libraries/sqlite/CVE-2025-29087.patch

diff --git a/pkgs/development/libraries/sqlite/CVE-2025-29087.patch b/pkgs/development/libraries/sqlite/CVE-2025-29087.patch
new file mode 100644
index 000000000000..23adde7123a4
--- /dev/null
+++ b/pkgs/development/libraries/sqlite/CVE-2025-29087.patch
@@ -0,0 +1,11 @@
+--- 1/sqlite3.c
++++ 2/sqlite3.c
+@@ -130218,7 +130218,7 @@ static void concatFuncCore(
+   for(i=0; i<argc; i++){
+     n += sqlite3_value_bytes(argv[i]);
+   }
+-  n += (argc-1)*nSep;
++  n += (argc-1)*(i64)nSep;
+   z = sqlite3_malloc64(n+1);
+   if( z==0 ){
+     sqlite3_result_error_nomem(context);
diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index c31cb5f6d04c..0639a2f3de66 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-6WkTH5PKefvGTVdyShA1c1iBVVpSYA2+acaeq3LJ/NE=";
   };
 
+  patches = [ ./CVE-2025-29087.patch ];
+
   outputs = [
     "bin"
     "dev"
