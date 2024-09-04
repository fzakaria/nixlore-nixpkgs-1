From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] userborn: run the nixos tests whenever the package gets updated
Date: Wed, 04 Sep 2024 08:15:32 +0000
Message-ID: <339469.patch.fc0d63ba274c@nixpkgs.nixlore.dev>
In-Reply-To: <339469@nixpkgs.nixlore.dev>
References: <339469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339469/commits/fc0d63ba274cbc66877b8267fc09d78203b4fc15
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/userborn/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/us/userborn/package.nix b/pkgs/by-name/us/userborn/package.nix
index 5b0f14eb396f..eee94b9f0ccf 100644
--- a/pkgs/by-name/us/userborn/package.nix
+++ b/pkgs/by-name/us/userborn/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   mkpasswd,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -33,6 +34,18 @@ rustPlatform.buildRustPackage rec {
 
   stripAllList = [ "bin" ];
 
+  passthru = {
+    tests = {
+      inherit (nixosTests)
+        userborn
+        userborn-mutable-users
+        userborn-mutable-etc
+        userborn-immutable-users
+        userborn-immutable-etc
+        ;
+    };
+  };
+
   meta = with lib; {
     homepage = "https://github.com/nikstur/userborn";
     description = "Declaratively bear (manage) Linux users and groups";
