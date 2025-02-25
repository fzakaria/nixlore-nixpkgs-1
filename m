From: "hakan-demirli" <ehdemirli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cacti: init at 7.0
Date: Tue, 25 Feb 2025 01:04:32 +0000
Message-ID: <384916.patch.134029ee0f33@nixpkgs.nixlore.dev>
In-Reply-To: <384916@nixpkgs.nixlore.dev>
References: <384916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384916/commits/134029ee0f33686bc8cc005aa782b722f3996c6f
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cacti/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ca/cacti/package.nix

diff --git a/pkgs/by-name/ca/cacti/package.nix b/pkgs/by-name/ca/cacti/package.nix
new file mode 100644
index 000000000000..d4865e1f8ce3
--- /dev/null
+++ b/pkgs/by-name/ca/cacti/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "cacti";
+  version = "7.0";
+
+  src = fetchFromGitHub {
+    owner = "HewlettPackard";
+    repo = "cacti";
+    rev = "1ffd8dfb10303d306ecd8d215320aea07651e878";
+    hash = "sha256-lrbrwKlaVvwEUDZA/n8I/zYNX3T8ltiBTYL94Ce5UQU=";
+  };
+
+  postPatch = ''
+    sed -i 's/-m64//g' cacti.mk
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    make -f makefile
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp cacti $out/bin/
+  '';
+
+  meta = {
+    description = "Integrated cache and memory access time, cycle time, area, leakage, and dynamic power model";
+    homepage = "http://www.hpl.hp.com/research/cacti/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hakan-demirli ];
+    platforms = lib.platforms.linux;
+    mainProgram = "cacti";
+  };
+}
