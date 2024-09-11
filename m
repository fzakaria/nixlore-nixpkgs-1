From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] devenv: rm test binaries
Date: Wed, 11 Sep 2024 10:22:44 +0000
Message-ID: <341178.patch.f87fedbb0b1d@nixpkgs.nixlore.dev>
In-Reply-To: <341178@nixpkgs.nixlore.dev>
References: <341178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341178/commits/f87fedbb0b1d304b60230c0933d86413ed8cb3e5
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this change the devenv package contained "devenv-run-tests"
and "xtask" test binaries.

(cherry picked from commit e574a549ab5c22d9d0405d2aed1ab4edeed5ad2e)
---
 pkgs/by-name/de/devenv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 9fc28e1ea267..38c87811560c 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -43,6 +43,8 @@ in rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-fCXAFVmKns8uglbzyCznoVFGCU+Veq0t1h8T7i1P5XQ=";
 
+  buildAndTestSubdir = "devenv";
+
   nativeBuildInputs = [ makeWrapper pkg-config ];
 
   buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [
