From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/35] su-exec: move to by-name
Date: Thu, 25 Jul 2024 20:39:50 +0000
Message-ID: <329997.patch.7b8adc065a9c@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/7b8adc065a9c17d1204008df1371c0905ba69bd2
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/su-exec/package.nix     | 27 +++++++++++++++++++++++++
 pkgs/tools/security/su-exec/default.nix | 27 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/su/su-exec/package.nix
 delete mode 100644 pkgs/tools/security/su-exec/default.nix

diff --git a/pkgs/by-name/su/su-exec/package.nix b/pkgs/by-name/su/su-exec/package.nix
new file mode 100644
index 000000000000..f9ab5d503f5b
--- /dev/null
+++ b/pkgs/by-name/su/su-exec/package.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "su-exec";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner  = "ncopa";
+    repo   = "su-exec";
+    rev    = "v${version}";
+    sha256 = "12vqlnpv48cjfh25sn98k1myc7h2wiv5qw2y2awgp6sipzv88abv";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -a su-exec $out/bin/su-exec
+  '';
+
+  meta = with lib; {
+    description = "switch user and group id and exec";
+    mainProgram = "su-exec";
+    homepage    = "https://github.com/ncopa/su-exec";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ zimbatm ];
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/security/su-exec/default.nix b/pkgs/tools/security/su-exec/default.nix
deleted file mode 100644
index f9ab5d503f5b..000000000000
--- a/pkgs/tools/security/su-exec/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, stdenv, fetchFromGitHub }:
-
-stdenv.mkDerivation rec {
-  pname = "su-exec";
-  version = "0.2";
-
-  src = fetchFromGitHub {
-    owner  = "ncopa";
-    repo   = "su-exec";
-    rev    = "v${version}";
-    sha256 = "12vqlnpv48cjfh25sn98k1myc7h2wiv5qw2y2awgp6sipzv88abv";
-  };
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -a su-exec $out/bin/su-exec
-  '';
-
-  meta = with lib; {
-    description = "switch user and group id and exec";
-    mainProgram = "su-exec";
-    homepage    = "https://github.com/ncopa/su-exec";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ zimbatm ];
-    platforms   = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a668a42d1277..c5aeaf70140e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12997,8 +12997,6 @@ with pkgs;
 
   structorizer = callPackage ../applications/graphics/structorizer { };
 
-  su-exec = callPackage ../tools/security/su-exec { };
-
   subberthehut = callPackage ../tools/misc/subberthehut { };
 
   subedit = callPackage ../tools/text/subedit { };
