From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] evcxr: add update script
Date: Sat, 26 Apr 2025 23:32:01 +0000
Message-ID: <402167.patch.b6c58863e40a@nixpkgs.nixlore.dev>
In-Reply-To: <402167@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167/commits/b6c58863e40a8861bf6c9fc4e42c93fef1fc0225
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evcxr/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
index e00902d7d4e6..707a02fb2302 100644
--- a/pkgs/by-name/ev/evcxr/package.nix
+++ b/pkgs/by-name/ev/evcxr/package.nix
@@ -11,6 +11,7 @@
   rustc,
   cmake,
   libiconv,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -82,6 +83,8 @@ rustPlatform.buildRustPackage rec {
       rm $out/bin/testing_runtime
     '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Evaluation context for Rust";
     homepage = "https://github.com/google/evcxr";
