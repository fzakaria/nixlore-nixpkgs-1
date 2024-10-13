From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] justbuild: add update script
Date: Sun, 13 Oct 2024 13:05:08 +0000
Message-ID: <348256.patch.8ac91a07dd13@nixpkgs.nixlore.dev>
In-Reply-To: <348256@nixpkgs.nixlore.dev>
References: <348256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348256/commits/8ac91a07dd139ed6f3c85f4ace047cb3ce8f3bc1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/justbuild/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
index d80cff4e7800..437d264560cc 100644
--- a/pkgs/by-name/ju/justbuild/package.nix
+++ b/pkgs/by-name/ju/justbuild/package.nix
@@ -24,6 +24,7 @@
   curl,
   libarchive,
 
+  nix-update-script,
   testers,
   justbuild,
 }:
@@ -171,6 +172,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
+    updateScript = nix-update-script { };
     tests.version = testers.testVersion {
       package = justbuild;
       command = "just version";
