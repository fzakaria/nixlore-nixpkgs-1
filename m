From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-keepassxc: use new Darwin SDK pattern
Date: Wed, 13 Nov 2024 06:51:49 +0000
Message-ID: <355599.patch.15e42a222f50@nixpkgs.nixlore.dev>
In-Reply-To: <355599@nixpkgs.nixlore.dev>
References: <355599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355599/commits/15e42a222f50cc8da20fa558bd5d6ca4a369293a
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-credential-keepassxc/default.nix  | 5 -----
 pkgs/top-level/all-packages.nix                              | 4 +---
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/applications/version-management/git-credential-keepassxc/default.nix b/pkgs/applications/version-management/git-credential-keepassxc/default.nix
index 3a85cff455b8..f327c8a1e537 100644
--- a/pkgs/applications/version-management/git-credential-keepassxc/default.nix
+++ b/pkgs/applications/version-management/git-credential-keepassxc/default.nix
@@ -1,9 +1,6 @@
 { lib
-, stdenv
 , rustPlatform
 , fetchFromGitHub
-, DiskArbitration
-, Foundation
 , withNotification ? false
 , withYubikey ? false
 , withStrictCaller ? false
@@ -23,8 +20,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-jBUp0jes4wtr8cmqceEBb6noqGkJUHbIfYgWOw5KMF4=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ DiskArbitration Foundation ];
-
   buildFeatures = []
     ++ lib.optional withNotification "notification"
     ++ lib.optional withYubikey "yubikey"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f3e57b21703..bdf7c09823b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1231,9 +1231,7 @@ with pkgs;
 
   git-cliff = callPackage ../applications/version-management/git-cliff { };
 
-  git-credential-keepassxc = darwin.apple_sdk_11_0.callPackage ../applications/version-management/git-credential-keepassxc {
-    inherit (darwin.apple_sdk.frameworks) DiskArbitration Foundation;
-  };
+  git-credential-keepassxc = callPackage ../applications/version-management/git-credential-keepassxc { };
 
   git-credential-manager = callPackage ../applications/version-management/git-credential-manager { };
 
