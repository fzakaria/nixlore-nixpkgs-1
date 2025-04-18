From: "3pleX-dev" <afuadajoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Fri, 18 Apr 2025 05:55:32 +0000
Message-ID: <399661.patch.1af9c271725d@nixpkgs.nixlore.dev>
In-Reply-To: <399661@nixpkgs.nixlore.dev>
References: <399661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399661/commits/1af9c271725d02d21365a3b3e28fe754e2be40a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b88be4d80c4ebc929927b050d3e2b919db4abc8)
---
 pkgs/by-name/ma/maturin/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
index 14bf7f343b71..54284893c728 100644
--- a/pkgs/by-name/ma/maturin/package.nix
+++ b/pkgs/by-name/ma/maturin/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
+  fetchpatch,
   darwin,
   libiconv,
   testers,
@@ -24,6 +25,16 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-kLTLUkOYQPdFOXyjBoPMT/2IMC2oILK+i/jY0iDjS2o=";
 
+  patches = [
+    # Sorts RECORD file in wheel archives to make them deterministic. See: https://github.com/NixOS/nixpkgs/issues/384708
+    # Remove on next bump https://github.com/PyO3/maturin/pull/2550
+    (fetchpatch {
+      name = "wheel-deterministic-record.patch";
+      url = "https://github.com/PyO3/maturin/commit/bade37e108514f4288c1dd6457119a257bf95db4.patch";
+      hash = "sha256-jcZ/NMHKFYQuOfR+fu5UPykEljUq3l/+ZAx0Tlyu3Zw=";
+    })
+  ];
+
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.Security
     libiconv
