From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] test-drive: fix aarch64 build
Date: Mon, 09 Sep 2024 15:09:22 +0000
Message-ID: <340796.patch.e295c34808e9@nixpkgs.nixlore.dev>
In-Reply-To: <340796@nixpkgs.nixlore.dev>
References: <340796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340796/commits/e295c34808e93670a5f0de13ed8642fe59b2c443
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/test-drive/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/test-drive/default.nix b/pkgs/development/libraries/test-drive/default.nix
index c31a249350ce..41fc83844287 100644
--- a/pkgs/development/libraries/test-drive/default.nix
+++ b/pkgs/development/libraries/test-drive/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     mesonEmulatorHook
   ];
 
+  mesonAutoFeatures = "auto";
+
   meta = with lib; {
     description = "Procedural Fortran testing framework";
     homepage = "https://github.com/fortran-lang/test-drive";
