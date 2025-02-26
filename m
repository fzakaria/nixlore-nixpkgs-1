From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cosmic-store: remove vergen env variables
Date: Wed, 26 Feb 2025 20:41:16 +0000
Message-ID: <385376.patch.4cd8b5832fb7@nixpkgs.nixlore.dev>
In-Reply-To: <385376@nixpkgs.nixlore.dev>
References: <385376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385376/commits/4cd8b5832fb78bf58a8f7c2960668ac81d025da3
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-store/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-store/package.nix b/pkgs/by-name/co/cosmic-store/package.nix
index 5bdb361b21ec..dd8045df753d 100644
--- a/pkgs/by-name/co/cosmic-store/package.nix
+++ b/pkgs/by-name/co/cosmic-store/package.nix
@@ -50,11 +50,6 @@ rustPlatform.buildRustPackage rec {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-store"
   ];
 
-  env = {
-    VERGEN_GIT_COMMIT_DATE = "2025-02-21";
-    VERGEN_GIT_SHA = src.rev;
-  };
-
   passthru = {
     updateScript = nix-update-script {
       extraArgs = [
