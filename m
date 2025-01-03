From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-vet: format using `nixfmt-rfc-style`
Date: Fri, 03 Jan 2025 06:01:28 +0000
Message-ID: <370510.patch.438f606c36b5@nixpkgs.nixlore.dev>
In-Reply-To: <370510@nixpkgs.nixlore.dev>
References: <370510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370510/commits/438f606c36b5a75d9d5fc33fc35a3540ea8638e2
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-vet/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-vet/default.nix b/pkgs/development/tools/rust/cargo-vet/default.nix
index 78ffc45759f0..eb608321d8c8 100644
--- a/pkgs/development/tools/rust/cargo-vet/default.nix
+++ b/pkgs/development/tools/rust/cargo-vet/default.nix
@@ -20,7 +20,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-M8sZzgSEMIB6pPVaE+tC18MCbwYaYpHOnhrEvm9JTso=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Security zlib.dev ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    Security
+    zlib.dev
+  ];
 
   # the test_project tests require internet access
   checkFlags = [
