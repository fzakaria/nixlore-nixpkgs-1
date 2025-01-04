From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] pam-reattach: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:10:46 +0000
Message-ID: <370995.patch.3fcf59e87590@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995/commits/3fcf59e875905a7dc2ea7ef00b8a65fa23661e19
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam-reattach/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pa/pam-reattach/package.nix b/pkgs/by-name/pa/pam-reattach/package.nix
index 6c3ccdf442dd..636757cec5ba 100644
--- a/pkgs/by-name/pa/pam-reattach/package.nix
+++ b/pkgs/by-name/pa/pam-reattach/package.nix
@@ -4,12 +4,8 @@
   fetchFromGitHub,
   cmake,
   openpam,
-  darwin,
 }:
 
-let
-  sdkOlderThan11 = lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "11.0";
-in
 stdenv.mkDerivation rec {
   pname = "pam_reattach";
   version = "1.3";
@@ -24,9 +20,9 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DCMAKE_OSX_ARCHITECTURES=${stdenv.hostPlatform.darwinArch}"
     "-DENABLE_CLI=ON"
-  ] ++ lib.optional sdkOlderThan11 "-DCMAKE_LIBRARY_PATH=${darwin.apple_sdk.sdk}/usr/lib";
+  ];
 
-  buildInputs = [ openpam ] ++ lib.optional sdkOlderThan11 darwin.apple_sdk.sdk;
+  buildInputs = [ openpam ];
 
   nativeBuildInputs = [ cmake ];
 
