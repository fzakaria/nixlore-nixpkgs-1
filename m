From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python3Packages.loralib: init at 0-unstable-2024-01-09
Date: Sat, 14 Dec 2024 08:52:51 +0000
Message-ID: <365139.patch.9ba9bf4ebba2@nixpkgs.nixlore.dev>
In-Reply-To: <365139@nixpkgs.nixlore.dev>
References: <365139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365139/commits/9ba9bf4ebba2cdb5709484412f1dc16e47d45238
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/loralib/default.nix        | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/loralib/default.nix

diff --git a/pkgs/development/python-modules/loralib/default.nix b/pkgs/development/python-modules/loralib/default.nix
new file mode 100644
index 000000000000..a64531fa4fa8
--- /dev/null
+++ b/pkgs/development/python-modules/loralib/default.nix
@@ -0,0 +1,30 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  # Dependencies
+  torch,
+}:
+buildPythonPackage rec {
+  pname = "loralib";
+  version = "0-unstable-2024-01-09";
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "LoRA";
+    rev = "4c0333854cb905966f8cc4e9a74068c1e507c7b7";
+    hash = "sha256-zx2IXcQcLCuVytMhGDhYEZGAV7AuQ6QWlOPlueUZjzM=";
+  };
+
+  propagatedBuildInputs = [
+    torch
+  ];
+
+  pythonImportsCheck = [ "loralib" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Implementation of \"LoRA: Low-Rank Adaptation of Large Language Models\"";
+    homepage = "https://arxiv.org/abs/2106.09685";
+    license = with lib.licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 92d8a1f917ee..b8019c5de270 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7671,6 +7671,8 @@ self: super: with self; {
 
   loqedapi = callPackage ../development/python-modules/loqedapi { };
 
+  loralib = callPackage ../development/python-modules/loralib { };
+
   losant-rest = callPackage ../development/python-modules/losant-rest { };
 
   lottie = callPackage ../development/python-modules/lottie { };
