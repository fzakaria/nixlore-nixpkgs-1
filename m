From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-web: drop
Date: Wed, 02 Oct 2024 06:33:43 +0000
Message-ID: <345866.patch.618913aa2660@nixpkgs.nixlore.dev>
In-Reply-To: <345866@nixpkgs.nixlore.dev>
References: <345866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345866/commits/618913aa26604dc32f4254a79a05c6e501083740
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-web/default.nix          | 28 -------------------
 pkgs/top-level/all-packages.nix               |  4 ---
 2 files changed, 32 deletions(-)
 delete mode 100644 pkgs/development/tools/rust/cargo-web/default.nix

diff --git a/pkgs/development/tools/rust/cargo-web/default.nix b/pkgs/development/tools/rust/cargo-web/default.nix
deleted file mode 100644
index 7bbc503fd128..000000000000
--- a/pkgs/development/tools/rust/cargo-web/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, openssl, perl, pkg-config, rustPlatform
-, CoreServices, Security
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-web";
-  version = "0.6.26";
-
-  src = fetchFromGitHub {
-    owner = "koute";
-    repo = pname;
-    rev = version;
-    sha256 = "1dl5brj5fnmxmwl130v36lvy4j64igdpdvjwmxw3jgg2c6r6b7cd";
-  };
-
-  cargoHash = "sha256-apPXSG8RV9hZ+jttn4XHhgmuLQ7344SQJna7Z/fu/mA=";
-
-  nativeBuildInputs = [ openssl perl pkg-config ];
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices Security ];
-
-  meta = with lib; {
-    description = "Cargo subcommand for the client-side Web";
-    mainProgram = "cargo-web";
-    homepage = "https://github.com/koute/cargo-web";
-    license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = with maintainers; [ kevincox ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12aace53e661..d27ec39fcb61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15628,10 +15628,6 @@ with pkgs;
   );
   buildRustCrateHelpers = callPackage ../build-support/rust/build-rust-crate/helpers.nix { };
 
-  cargo-web = callPackage ../development/tools/rust/cargo-web {
-    inherit (darwin.apple_sdk.frameworks) CoreServices Security;
-  };
-
   cargo-flamegraph = callPackage ../development/tools/rust/cargo-flamegraph {
     inherit (darwin.apple_sdk.frameworks) Security;
     inherit (linuxPackages) perf;
