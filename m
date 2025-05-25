From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] buildRustCrate: change `outputDev` from `listOf str` to `str`
Date: Sun, 25 May 2025 12:27:27 +0000
Message-ID: <410779.patch.08c6ff6fd6f4@nixpkgs.nixlore.dev>
In-Reply-To: <410779@nixpkgs.nixlore.dev>
References: <410779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410779/commits/08c6ff6fd6f4811771e64d3ee37b7fbc4b00bcdc
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`outputDev` is not expect any `listOf str`, only `str`.
This is the only instance of `outputDev` being set to a list in nixpkgs.
This error was likely masked by `toString` behavior for lists.
---
 pkgs/build-support/rust/build-rust-crate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index f7cd3a421eb9..16ae8ddae437 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -453,7 +453,7 @@ lib.makeOverridable
               "out"
               "lib"
             ];
-        outputDev = if buildTests then [ "out" ] else [ "lib" ];
+        outputDev = if buildTests then "out" else "lib";
 
         meta = {
           mainProgram = crateName;
