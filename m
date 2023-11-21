From: "deadendpl" <123810408+deadendpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] added cp-p
Date: Tue, 21 Nov 2023 17:30:28 +0000
Message-ID: <269005.patch.a3613a65e3a0@nixpkgs.nixlore.dev>
In-Reply-To: <269005@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005/commits/a3613a65e3a0a81d842b507ac2e5dbe8ddb76664
X-GitHub-Login: deadendpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cp-p/default.nix | 31 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/misc/cp-p/default.nix

diff --git a/pkgs/tools/misc/cp-p/default.nix b/pkgs/tools/misc/cp-p/default.nix
new file mode 100644
index 000000000000..67c2141819bb
--- /dev/null
+++ b/pkgs/tools/misc/cp-p/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, stdenv
+, fetchFromGitHub }:
+
+stdenv.mkDerivation {
+  name = "cp-p";
+  pname = "cp-p";
+
+  src = fetchFromGitHub {
+    owner = "Naheel-Azawy";
+    repo = "cp-p";
+    rev = "2e97ba534a5892c47a0317a038b19bcda221e5e6";
+    sha256 = "1ki8bp33d9xf4jinr0isvkxq3i86xi1kkv2f5x54as6i0yz9w7iq";
+  };
+  
+  # this cancels automatic make
+  dontBuild = true;
+  
+  installPhase = ''
+    mkdir -p $out/bin
+    cp cp-p mv-p $out/bin/
+  '';
+
+  meta = {
+    homepage = "https://github.com/Naheel-Azawy/cp-p";
+    description = "cp (and mv), with progress";
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.all;
+   }; 
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56c6c19f31c5..6ab93854ba2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -566,6 +566,8 @@ with pkgs;
 
   copilot-cli = callPackage ../tools/admin/copilot-cli { };
 
+  cp-p = callPackage ../tools/misc/cp-p {};
+
   cp210x-program = callPackage ../tools/misc/cp210x-program { };
 
   cp437 = callPackage ../tools/misc/cp437 { };
