From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-nomad: migrate to new apple-sdk structure, move to by-name
Date: Wed, 06 Nov 2024 19:47:40 +0000
Message-ID: <354071.patch.900cd2c65a27@nixpkgs.nixlore.dev>
In-Reply-To: <354071@nixpkgs.nixlore.dev>
References: <354071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354071/commits/900cd2c65a27f06e492875863d85a1abb3350ee7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-nomad/default.nix  | 32 -------------------
 pkgs/by-name/gi/git-nomad/package.nix         | 31 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 31 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-nomad/default.nix
 create mode 100644 pkgs/by-name/gi/git-nomad/package.nix

diff --git a/pkgs/applications/version-management/git-nomad/default.nix b/pkgs/applications/version-management/git-nomad/default.nix
deleted file mode 100644
index 566a032f9b20..000000000000
--- a/pkgs/applications/version-management/git-nomad/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub, stdenv, darwin, git }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "git-nomad";
-  version = "0.7.1";
-
-  src = fetchFromGitHub {
-    owner = "rraval";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-N+iPr389l9PDfJIhvRL6ziGSPI6pgvfdGX6wxmapLhA=";
-  };
-
-  cargoHash = "sha256-7CZC29y9dLpyanolO+epKd0KwmRc1iGY+sPM9f/j5hk=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.SystemConfiguration
-  ];
-
-  nativeCheckInputs = [
-    git
-  ];
-
-  meta = with lib; {
-    description = "Synchronize work-in-progress git branches in a light weight fashion";
-    homepage = "https://github.com/rraval/git-nomad";
-    changelog = "https://github.com/rraval/git-nomad/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rraval ];
-    mainProgram = "git-nomad";
-  };
-}
diff --git a/pkgs/by-name/gi/git-nomad/package.nix b/pkgs/by-name/gi/git-nomad/package.nix
new file mode 100644
index 000000000000..659a342247c9
--- /dev/null
+++ b/pkgs/by-name/gi/git-nomad/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  git,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "git-nomad";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "rraval";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-N+iPr389l9PDfJIhvRL6ziGSPI6pgvfdGX6wxmapLhA=";
+  };
+
+  cargoHash = "sha256-7CZC29y9dLpyanolO+epKd0KwmRc1iGY+sPM9f/j5hk=";
+
+  nativeCheckInputs = [ git ];
+
+  meta = with lib; {
+    description = "Synchronize work-in-progress git branches in a light weight fashion";
+    homepage = "https://github.com/rraval/git-nomad";
+    changelog = "https://github.com/rraval/git-nomad/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rraval ];
+    mainProgram = "git-nomad";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dcb755b53f1a..9bcedb06eaba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2249,8 +2249,6 @@ with pkgs;
 
   git-machete = python3Packages.callPackage ../applications/version-management/git-machete { };
 
-  git-nomad = callPackage ../applications/version-management/git-nomad { };
-
   git-octopus = callPackage ../applications/version-management/git-octopus { };
 
   git-open = callPackage ../applications/version-management/git-open { };
