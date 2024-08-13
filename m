From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hop-cli: remove pkg
Date: Tue, 13 Aug 2024 15:32:54 +0000
Message-ID: <334418.patch.e30a879e01d2@nixpkgs.nixlore.dev>
In-Reply-To: <334418@nixpkgs.nixlore.dev>
References: <334418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334418/commits/e30a879e01d206e09d220f9321a96f1c84c6ba0d
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/hop-cli/default.nix | 50 ----------------------------
 pkgs/top-level/all-packages.nix      |  4 +--
 2 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/tools/admin/hop-cli/default.nix

diff --git a/pkgs/tools/admin/hop-cli/default.nix b/pkgs/tools/admin/hop-cli/default.nix
deleted file mode 100644
index 35afd0546fe1..000000000000
--- a/pkgs/tools/admin/hop-cli/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, openssl
-, stdenv
-, CoreServices
-, Security
-, SystemConfiguration
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "hop-cli";
-  version = "0.2.61";
-
-  src = fetchFromGitHub {
-    owner = "hopinc";
-    repo = "cli";
-    rev = "v${version}";
-    hash = "sha256-omKLUe4JxF3SN4FHbO6YpIRt97f8wWY3oy7VHfvONRc=";
-  };
-
-  cargoHash = "sha256-yZKTVF810v27CnjwocEE2KYtrXggdEFPbKH5/4MMMhQ=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-  ] ++ lib.optionals stdenv.isDarwin [
-    CoreServices Security SystemConfiguration
-  ];
-
-  OPENSSL_NO_VENDOR = 1;
-
-  checkFlags = [
-    # This test fails on read-only filesystems
-    "--skip=commands::volumes::utils::test::test_parse_target_from_path_like"
-  ];
-
-  meta = with lib; {
-    mainProgram = "hop";
-    description = "Interact with Hop in your terminal";
-    homepage = "https://github.com/hopinc/cli";
-    changelog = "https://github.com/hopinc/cli/releases/tag/v${version}";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ techknowlogick ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac8a7d3cce8b..740f29c2eee0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15479,9 +15479,7 @@ with pkgs;
 
   hop = callPackage ../development/compilers/hop { };
 
-  hop-cli = callPackage ../tools/admin/hop-cli {
-    inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
-  };
+  hop-cli = throw "hop-cli has been removed as the service has been shut-down"; #Added 2024-08-13
 
   falcon = callPackage ../development/interpreters/falcon {
     stdenv = gcc10Stdenv;
