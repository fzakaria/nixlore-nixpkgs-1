From: "gwg313" <gwg313@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Revert "sesh: init at 0.12.0"
Date: Mon, 05 Feb 2024 22:30:26 +0000
Message-ID: <286576.patch.0d69769a55c3@nixpkgs.nixlore.dev>
In-Reply-To: <286576@nixpkgs.nixlore.dev>
References: <286576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286576/commits/0d69769a55c3f38d3d6d42231c1daaef7d5305a3
X-GitHub-Login: gwg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 136849e3c16e901bc9adaa8c43ecd7df4f79ec2d.
---
 pkgs/tools/misc/sesh/default.nix | 28 ----------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 2 files changed, 30 deletions(-)
 delete mode 100644 pkgs/tools/misc/sesh/default.nix

diff --git a/pkgs/tools/misc/sesh/default.nix b/pkgs/tools/misc/sesh/default.nix
deleted file mode 100644
index ba0bbb07217d..000000000000
--- a/pkgs/tools/misc/sesh/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-}:
-buildGoModule rec {
-  pname = "sesh";
-  version = "0.12.0";
-
-  src = fetchFromGitHub {
-    owner = "joshmedeski";
-    repo = "sesh";
-    rev = "v${version}";
-    sha256 = "sha256-m/EcWh4wfna9PB/NN+MCRUsz5Er0OZ70AAumlKdrm/s=";
-  };
-
-  vendorHash = "sha256-zt1/gE4bVj+3yr9n0kT2FMYMEmiooy3k1lQ77rN6sTk=";
-
-  ldflags = ["-s" "-w"];
-
-  meta = {
-    description = "Smart session manager for the terminal";
-    homepage = "https://github.com/joshmedeski/sesh";
-    changelog = "https://github.com/joshmedeski/sesh/releases/tag/${src.rev}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [gwg313];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9570e1c8e164..441a1439b1c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2030,8 +2030,6 @@ with pkgs;
 
   sdkmanager = with python3Packages; toPythonApplication sdkmanager;
 
-  sesh = callPackage ../tools/misc/sesh { };
-
   sgrep = callPackage ../tools/text/sgrep { };
 
   shaperglot = with python3Packages; toPythonApplication shaperglot;
