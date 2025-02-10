From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] kismet: add nixosTests passthru
Date: Mon, 10 Feb 2025 05:20:42 +0000
Message-ID: <380819.patch.d9d186e18dc4@nixpkgs.nixlore.dev>
In-Reply-To: <380819@nixpkgs.nixlore.dev>
References: <380819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380819/commits/d9d186e18dc4d53996a05813ec3e78c3f7c67210
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kismet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ki/kismet/package.nix b/pkgs/by-name/ki/kismet/package.nix
index 9bb47dc7c7ca..cc38baff02f9 100644
--- a/pkgs/by-name/ki/kismet/package.nix
+++ b/pkgs/by-name/ki/kismet/package.nix
@@ -15,6 +15,7 @@
   lm_sensors,
   networkmanager,
   nix-update-script,
+  nixosTests,
   pcre2,
   pkg-config,
   openssl,
@@ -115,6 +116,7 @@ stdenv.mkDerivation (finalPackage: {
   enableParallelBuilding = true;
 
   passthru = {
+    tests.kismet = nixosTests.kismet;
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
