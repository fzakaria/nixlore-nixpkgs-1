From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itk: 5.4.2 -> 5.4.3
Date: Sat, 05 Apr 2025 16:27:59 +0000
Message-ID: <396375.patch.6182f558c8a3@nixpkgs.nixlore.dev>
In-Reply-To: <396375@nixpkgs.nixlore.dev>
References: <396375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396375/commits/6182f558c8a392cc8049742dbdae516aa5c44d28
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/itk/5.2.x.nix   | 2 +-
 pkgs/development/libraries/itk/5.x.nix     | 6 +++---
 pkgs/development/libraries/itk/generic.nix | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/itk/5.2.x.nix b/pkgs/development/libraries/itk/5.2.x.nix
index e50f2bbca494..1ce394e0e018 100644
--- a/pkgs/development/libraries/itk/5.2.x.nix
+++ b/pkgs/development/libraries/itk/5.2.x.nix
@@ -1,5 +1,5 @@
 import ./generic.nix rec {
   version = "5.2.1";
-  rev = "v${version}";
+  tag = "v${version}";
   sourceSha256 = "sha256-KaVe9FMGm4ZVMpwAT12fA67T0qZS3ZueiI8z85+xSwE=";
 }
diff --git a/pkgs/development/libraries/itk/5.x.nix b/pkgs/development/libraries/itk/5.x.nix
index 2398715a6ba3..c9a42bb9bf32 100644
--- a/pkgs/development/libraries/itk/5.x.nix
+++ b/pkgs/development/libraries/itk/5.x.nix
@@ -1,5 +1,5 @@
 import ./generic.nix rec {
-  version = "5.4.2";
-  rev = "refs/tags/v${version}";
-  sourceSha256 = "sha256-aQAqh0Z01JqKm78cmxkpC/+gbdx6wTJQh34c1lN+DR0=";
+  version = "5.4.3";
+  tag = "v${version}";
+  sourceSha256 = "sha256-Ve9AzgzePYb6mJ6OZ6C4YeiggCd4WBxB4Xu3ju5HhAg=";
 }
diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
index e7662019f5e6..52cc554fd044 100644
--- a/pkgs/development/libraries/itk/generic.nix
+++ b/pkgs/development/libraries/itk/generic.nix
@@ -1,6 +1,6 @@
 {
   version,
-  rev,
+  tag,
   sourceSha256,
 }:
 
@@ -75,7 +75,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "InsightSoftwareConsortium";
     repo = "ITK";
-    inherit rev;
+    inherit tag;
     sha256 = sourceSha256;
   };
 
