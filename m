From: "Soham Chowdhury" <evertedsphere@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Ensure sudachi-rs patch is also applied when building sudachipy
Date: Sat, 15 Mar 2025 10:44:42 +0000
Message-ID: <390098.patch.1b0d64b274b9@nixpkgs.nixlore.dev>
In-Reply-To: <390098@nixpkgs.nixlore.dev>
References: <390098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390098/commits/1b0d64b274b918804aadfa8b5c2c81c75c238940
X-GitHub-Login: evertedsphere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sudachipy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sudachipy/default.nix b/pkgs/development/python-modules/sudachipy/default.nix
index 1aae53dafc49..6713192499e8 100644
--- a/pkgs/development/python-modules/sudachipy/default.nix
+++ b/pkgs/development/python-modules/sudachipy/default.nix
@@ -18,6 +18,8 @@ buildPythonPackage rec {
   pname = "sudachipy";
   inherit (sudachi-rs) src version;
 
+  patches = sudachi-rs.cargoPatches;
+
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     name = "${pname}-${version}";
