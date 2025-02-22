From: "cloudripper" <70971768+cloudripper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kraft: 0.9.4 -> 0.11.3
Date: Sat, 22 Feb 2025 17:54:06 +0000
Message-ID: <384304.patch.43e64bebd6e3@nixpkgs.nixlore.dev>
In-Reply-To: <384304@nixpkgs.nixlore.dev>
References: <384304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384304/commits/43e64bebd6e3ecd4233f035090bae4114225557d
X-GitHub-Login: cloudripper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kraft/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/kr/kraft/package.nix b/pkgs/by-name/kr/kraft/package.nix
index 257cae733dad..577c96af42e7 100644
--- a/pkgs/by-name/kr/kraft/package.nix
+++ b/pkgs/by-name/kr/kraft/package.nix
@@ -5,23 +5,26 @@
   fetchFromGitHub,
   pkg-config,
   btrfs-progs,
+  go_1_24,
   gpgme,
   nix-update-script,
 }:
 
-buildGoModule rec {
+# Current default is version 1.23.6. Requirement is >= 1.24.
+buildGoModule.override { go = go_1_24; } rec {
   pname = "kraftkit";
-  version = "0.9.4";
+  version = "0.11.3";
 
   src = fetchFromGitHub {
     owner = "unikraft";
     repo = "kraftkit";
     rev = "v${version}";
-    hash = "sha256-4+3yMx/Vf4aZKC5GRhnAeH4oaJ0Rbz8oXptMtPV+5tA=";
+    hash = "sha256-ANqcE//21zbs2hNS/b7et1TfJB6DxBC9jXQXsmD70Zw=";
   };
 
   nativeBuildInputs = [
     pkg-config
+    go_1_24
   ];
 
   buildInputs =
@@ -32,7 +35,7 @@ buildGoModule rec {
       btrfs-progs
     ];
 
-  vendorHash = "sha256-uyoIlNhgL684f+3+I4CFc+iuMRdI5WAUr7dWr0Bt6bA=";
+  vendorHash = "sha256-1nlMiMDBCIFmF58ttFm3I3M5eSTP0qrYyZNmfewXaZk=";
 
   ldflags = [
     "-s"
