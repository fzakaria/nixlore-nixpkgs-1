From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f3d: 3.1.0 -> 3.2.0 https://github.com/f3d-app/f3d/compare/v3.1.0..v3.2.0
Date: Tue, 08 Jul 2025 18:13:40 +0000
Message-ID: <423550.patch.552976763171@nixpkgs.nixlore.dev>
In-Reply-To: <423550@nixpkgs.nixlore.dev>
References: <423550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423550/commits/552976763171431c4c79242ce05d8bb7b2c522dc
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f3/f3d/package.nix | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 61e76ec1d8c8..99828cc959e9 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation rec {
   pname = "f3d";
-  version = "3.1.0";
+  version = "3.2.0";
 
   outputs = [ "out" ] ++ lib.optionals withManual [ "man" ];
 
@@ -33,25 +33,9 @@ stdenv.mkDerivation rec {
     owner = "f3d-app";
     repo = "f3d";
     tag = "v${version}";
-    hash = "sha256-QJQlZXUZyWhpYteHoIsGOj1jdf3Lpy/BMXopeto4IRo=";
+    hash = "sha256-p1Cqam3sYDXJCU1A2sC/fV1ohxS3FGiVrxeGooNXVBQ=";
   };
 
-  patches = [
-    # https://github.com/f3d-app/f3d/pull/2155
-    (fetchpatch {
-      name = "add-missing-include.patch";
-      url = "https://github.com/f3d-app/f3d/commit/3814f3356d888ce59bbe6eda0293c2de73b0c89a.patch";
-      hash = "sha256-TeV8byIxX6PBEW06/sS7kHaSS99S88WiyzjHZ/Zh5x4=";
-    })
-
-    # https://github.com/f3d-app/f3d/pull/2286
-    (fetchpatch {
-      name = "fix_assimp_6_0_configuration.patch";
-      url = "https://github.com/f3d-app/f3d/commit/9bed68ef2b5425c9600c81a7245f13ed2d4079b8.patch";
-      hash = "sha256-u4VQiTTgFSYxdJ3wvQUfSTt2fcsXBO3p15f/cNRRCHo=";
-    })
-  ];
-
   nativeBuildInputs =
     [
       cmake
