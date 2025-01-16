From: "FluffoCJ" <cj.inbx08@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statcat: init at 3.1.0.beta
Date: Thu, 16 Jan 2025 22:20:33 +0000
Message-ID: <374390.patch.42a2b18e024b@nixpkgs.nixlore.dev>
In-Reply-To: <374390@nixpkgs.nixlore.dev>
References: <374390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374390/commits/42a2b18e024be1e6ce4c468e9fbac8fafea116a7
X-GitHub-Login: 141CJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/statcat/default.nix | 36 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/misc/statcat/default.nix

diff --git a/pkgs/tools/misc/statcat/default.nix b/pkgs/tools/misc/statcat/default.nix
new file mode 100644
index 000000000000..a15b7d0814be
--- /dev/null
+++ b/pkgs/tools/misc/statcat/default.nix
@@ -0,0 +1,36 @@
+{ pkgs ? import <nixpkgs> {} }:
+
+let
+  lib = pkgs.lib;
+  rustPlatform = pkgs.rustPlatform;
+  fetchFromGitHub = pkgs.fetchFromGitHub;
+in
+
+rustPlatform.buildRustPackage rec {
+  pname = "statcat";
+  version = "3.1.0.beta";
+
+  src = fetchFromGitHub {
+    owner = "FluffoCJ";
+    repo = "StatCat";
+    rev = "main";
+    hash = "sha256-HbFvBg91ymG7shzNMnT1HrZ4oj+x3LJsP7IM6yHXEb4=";
+  };
+
+  cargoLock = {
+    lockFile = ./Cargo.lock;
+  };
+
+  postPatch = ''
+    ln -s ${./Cargo.lock} Cargo.lock
+  '';
+
+  meta = {
+    description = "Configurable Linux System Fetch Written In Rust";
+    homepage = "https://github.com/FluffoCJ/StatCat";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ FluffoCJ ];
+    mainProgram = "statcat";
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42d2f8e9ef91..7fa8b4e42308 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -280,6 +280,8 @@ with pkgs;
 
   cewl = callPackage ../tools/security/cewl { };
 
+  statcat = callPackage ../tools/misc/statcat { };
+
   chef-cli = callPackage ../tools/misc/chef-cli { };
 
   checkov = callPackage ../development/tools/analysis/checkov { };
