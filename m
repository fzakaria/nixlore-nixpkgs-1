From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yj: add meta.mainProgram, move to by-name
Date: Wed, 24 Jan 2024 18:56:36 +0000
Message-ID: <283561.patch.c9a1fcde03a2@nixpkgs.nixlore.dev>
In-Reply-To: <283561@nixpkgs.nixlore.dev>
References: <283561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283561/commits/c9a1fcde03a2e3811ba7c6ae36ba6c698b873518
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yj/yj/package.nix        | 25 +++++++++++++++++++++++++
 pkgs/development/tools/yj/default.nix | 24 ------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 25 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/yj/yj/package.nix
 delete mode 100644 pkgs/development/tools/yj/default.nix

diff --git a/pkgs/by-name/yj/yj/package.nix b/pkgs/by-name/yj/yj/package.nix
new file mode 100644
index 000000000000..ae4597619583
--- /dev/null
+++ b/pkgs/by-name/yj/yj/package.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "yj";
+  version = "5.1.0";
+
+  src = fetchFromGitHub {
+    owner = "sclevine";
+    repo = "yj";
+    rev = "v${version}";
+    hash = "sha256-lsn5lxtix5W7po6nzvGcHmifbyhrtHgvaKYT7RPPCOg=";
+  };
+
+  vendorHash = "sha256-NeSOoL9wtFzq6ba8ghseB6D+Qq8Z5holQExcAUbtYrs=";
+
+  ldflags = [ "-s" "-w" "-X main.Version=${version}" ];
+
+  meta = with lib; {
+    description = "Convert YAML <=> TOML <=> JSON <=> HCL";
+    license = licenses.asl20;
+    mainProgram = "yj";
+    maintainers = with maintainers; [ Profpatsch ];
+    homepage = "https://github.com/sclevine/yj";
+  };
+}
diff --git a/pkgs/development/tools/yj/default.nix b/pkgs/development/tools/yj/default.nix
deleted file mode 100644
index 150278c0ac4d..000000000000
--- a/pkgs/development/tools/yj/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "yj";
-  version = "5.1.0";
-
-  src = fetchFromGitHub {
-    owner = "sclevine";
-    repo = "yj";
-    rev = "v${version}";
-    hash = "sha256-lsn5lxtix5W7po6nzvGcHmifbyhrtHgvaKYT7RPPCOg=";
-  };
-
-  vendorHash = "sha256-NeSOoL9wtFzq6ba8ghseB6D+Qq8Z5holQExcAUbtYrs=";
-
-  ldflags = [ "-s" "-w" "-X main.Version=${version}" ];
-
-  meta = with lib; {
-    description = "Convert YAML <=> TOML <=> JSON <=> HCL";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ Profpatsch ];
-    homepage = "https://github.com/sclevine/yj";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c76ff285563..7e80c7b5233a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15155,8 +15155,6 @@ with pkgs;
     haskellPackages = haskell.packages.ghc810;
   };
 
-  yj = callPackage ../development/tools/yj { };
-
   yaydl = callPackage ../tools/video/yaydl {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
