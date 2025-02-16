From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxipng: fix build on aarch64-linux
Date: Sun, 16 Feb 2025 11:53:45 +0000
Message-ID: <382544.patch.53c92507665e@nixpkgs.nixlore.dev>
In-Reply-To: <382544@nixpkgs.nixlore.dev>
References: <382544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382544/commits/53c92507665ed563075b1ff9b74d33028cb69e75
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build fails with error: linker `aarch64-linux-gnu-gcc` not found
In my testing, it doesn't seem to be necessary to run aarch64 inside a
qemu vm.
---
 pkgs/by-name/ox/oxipng/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ox/oxipng/package.nix b/pkgs/by-name/ox/oxipng/package.nix
index b661fd536110..461522b2f3f2 100644
--- a/pkgs/by-name/ox/oxipng/package.nix
+++ b/pkgs/by-name/ox/oxipng/package.nix
@@ -1,9 +1,7 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   rustPlatform,
-  qemu,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -21,8 +19,11 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-Z0otTCFwtGuSC1XBM3jcgGDFPZuMzQikZaYCnR+S6Us=";
 
-  # See https://github.com/shssoichiro/oxipng/blob/14b8b0e93a/.cargo/config.toml#L5
-  nativeCheckInputs = [ qemu ];
+  # don't require qemu for aarch64-linux tests
+  # error: linker `aarch64-linux-gnu-gcc` not found
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
 
   meta = {
     homepage = "https://github.com/shssoichiro/oxipng";
