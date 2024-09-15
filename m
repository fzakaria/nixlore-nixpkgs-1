From: "ThoFrank" <thomas@franks-im-web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ravedude: add darwin support
Date: Sun, 15 Sep 2024 06:35:21 +0000
Message-ID: <341988.patch.ee8e2d9ac51c@nixpkgs.nixlore.dev>
In-Reply-To: <341988@nixpkgs.nixlore.dev>
References: <341988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341988/commits/ee8e2d9ac51c94f97fc96f2837c9d39e4711fff1
X-GitHub-Login: ThoFrank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/ravedude/default.nix | 10 +++++++---
 pkgs/top-level/all-packages.nix                  |  4 +++-
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/rust/ravedude/default.nix b/pkgs/development/tools/rust/ravedude/default.nix
index 36777a2075a7..6fcc43a2a79b 100644
--- a/pkgs/development/tools/rust/ravedude/default.nix
+++ b/pkgs/development/tools/rust/ravedude/default.nix
@@ -8,6 +8,8 @@
 , nix-update-script
 , testers
 , ravedude
+, stdenv
+, IOKit
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -21,9 +23,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-HeFmQsgr6uHrWi6s5sMQ6n63a44Msarb5p0+wUzKFkE=";
 
-  nativeBuildInputs = [ pkg-config makeBinaryWrapper ];
+  nativeBuildInputs = [ makeBinaryWrapper ] ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
-  buildInputs = [ udev ];
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [ udev ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ IOKit ];
 
   postInstall = ''
     wrapProgram $out/bin/ravedude --suffix PATH : ${lib.makeBinPath [ avrdude ]}
@@ -41,7 +45,7 @@ rustPlatform.buildRustPackage rec {
     description = "Tool to easily flash code onto an AVR microcontroller with avrdude";
     homepage = "https://crates.io/crates/ravedude";
     license = with licenses; [ mit /* or */ asl20 ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ rvarago liff ];
     mainProgram = "ravedude";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92bc0ac82acb..5781520223de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15663,7 +15663,9 @@ with pkgs;
 
   pest-ide-tools = callPackage ../development/tools/misc/pest-ide-tools { };
 
-  ravedude = callPackage ../development/tools/rust/ravedude { };
+  ravedude = callPackage ../development/tools/rust/ravedude {
+    inherit (darwin.apple_sdk.frameworks) IOKit;
+  };
 
   ra-multiplex = callPackage ../development/tools/rust/ra-multiplex {};
 
