From: "deadendpl" <123810408+deadendpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] Moved cp-p with changes
Date: Tue, 21 Nov 2023 17:30:32 +0000
Message-ID: <269005.patch.6f58630c2542@nixpkgs.nixlore.dev>
In-Reply-To: <269005@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005/commits/6f58630c254255744e2a205f4332eabb646af6f1
X-GitHub-Login: deadendpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cp-p/default.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/cp/cp-p/default.nix

diff --git a/pkgs/by-name/cp/cp-p/default.nix b/pkgs/by-name/cp/cp-p/default.nix
new file mode 100644
index 000000000000..43bbfc42bbf4
--- /dev/null
+++ b/pkgs/by-name/cp/cp-p/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, stdenv
+, fetchFromGitHub }:
+
+stdenv.mkDerivation {
+  pname = "cp-p";
+  version = "unstable-2022-08-07";
+
+  src = fetchFromGitHub {
+    owner = "Naheel-Azawy";
+    repo = "cp-p";
+    rev = "2e97ba534a5892c47a0317a038b19bcda221e5e6";
+    sha256 = "1ki8bp33d9xf4jinr0isvkxq3i86xi1kkv2f5x54as6i0yz9w7iq";
+  };
+  
+  makeFlags = [ "PREFIX=$(out)" "BINPREFIX=$(PREFIX)/bin" ]; 
+
+  meta = {
+    homepage = "https://github.com/Naheel-Azawy/cp-p";
+    description = "cp (and mv), with progress";
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [ deadendpl ];
+    platforms = lib.platforms.all;
+  }; 
+}
