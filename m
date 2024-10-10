From: "Peter Downs" <github@peterdowns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-search-cli: unstable-2023-09-12 -> v0.2.0+commit.7d6b4c5
Date: Thu, 10 Oct 2024 18:23:35 +0000
Message-ID: <347778.patch.f594aa0398ef@nixpkgs.nixlore.dev>
In-Reply-To: <347778@nixpkgs.nixlore.dev>
References: <347778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347778/commits/f594aa0398ef04f07694adb37b7a176d061c466a
X-GitHub-Login: peterldowns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |  6 ++++
 pkgs/by-name/ni/nix-search-cli/package.nix | 39 ++++++++++++++--------
 2 files changed, 32 insertions(+), 13 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5b2f39708c7e..794dd6be9d74 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16469,6 +16469,12 @@
     githubId = 722550;
     name = "Peter Hoeg";
   };
+  peterldowns = {
+    name = "Peter Downs";
+    email = "github@peterdowns.com";
+    github = "peterldowns";
+    githubId = 824173;
+  };
   peterromfeldhk = {
     email = "peter.romfeld.hk@gmail.com";
     github = "peterromfeldhk";
diff --git a/pkgs/by-name/ni/nix-search-cli/package.nix b/pkgs/by-name/ni/nix-search-cli/package.nix
index daf80cf9a772..9165c6357652 100644
--- a/pkgs/by-name/ni/nix-search-cli/package.nix
+++ b/pkgs/by-name/ni/nix-search-cli/package.nix
@@ -1,33 +1,46 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
-, unstableGitUpdater
 }:
 
-buildGoModule {
+let
+  # latest release version, without "v" prefix and "+commit" build metadata
+  # semver information:
+  # https://github.com/peterldowns/nix-search-cli/releases/tag/v0.2%2Bcommit.7d6b4c5
+  version = "0.2.0";
+  commit = "7d6b4c5";
+  srcHash = "sha256-0Zms/QVCUKxILLLJYsaodSW64DJrVr/yB13SnNL8+Wg=";
+  vendorHash = "sha256-RZuB0aRiMSccPhX30cGKBBEMCSvmC6r53dWaqDYbmyA=";
+in buildGoModule {
   pname = "nix-search-cli";
-  version = "0-unstable-2023-09-12";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "peterldowns";
     repo = "nix-search-cli";
-    rev = "f3f1c53c72dadac06472a7112aeb486ab5dda695";
-    hash = "sha256-YM1Lf7py79rU8aJE0PfQaMr5JWx5J1covUf1aCjRkc8=";
+    rev = "7d6b4c501ee448dc2e5c123aa4c6d9db44a6dd12";
+    hash = srcHash;
   };
+  inherit vendorHash;
 
-  vendorHash = "sha256-JDOu7YdX9ztMZt0EFAMz++gD7n+Mn1VOe5g6XwrgS5M=";
-
-  passthru.updateScript = unstableGitUpdater {
-    # Almost every commit is tagged as "release-<unix-time>-<commit>", software doesn't keep track of its version
-    # Using 0 feels closer to what the tagging is trying to express
-    hardcodeZeroVersion = true;
-  };
+  # These should match the options defined in the upstream repo:
+  # https://github.com/peterldowns/nix-search-cli/blob/main/flake.nix
+  ldflags = [
+    "-X main.Version=${version}"
+    "-X main.Commit=${commit}"
+  ];
+  GOWORK = "off";
+  modRoot = ".";
+  doCheck = false;
+  subPackages = [
+    "cmd/nix-search"
+  ];
 
   meta = with lib; {
     description = "CLI for searching packages on search.nixos.org";
     homepage = "https://github.com/peterldowns/nix-search-cli";
     license = licenses.mit;
-    maintainers = with maintainers; [ donovanglover ];
+    maintainers = with maintainers; [ donovanglover peterldowns ];
     platforms = platforms.all;
     mainProgram = "nix-search";
   };
