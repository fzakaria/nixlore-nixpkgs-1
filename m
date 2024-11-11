From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] stargazer: use new Darwin SDK pattern
Date: Mon, 11 Nov 2024 08:13:01 +0000
Message-ID: <355156.patch.d9cb907af48e@nixpkgs.nixlore.dev>
In-Reply-To: <355156@nixpkgs.nixlore.dev>
References: <355156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355156/commits/d9cb907af48e27fb7a79567ae3d811840106053a
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gemini/stargazer/default.nix | 4 ----
 pkgs/top-level/all-packages.nix           | 4 +---
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/servers/gemini/stargazer/default.nix b/pkgs/servers/gemini/stargazer/default.nix
index 4c6b178ae37b..3bc5bc00632c 100644
--- a/pkgs/servers/gemini/stargazer/default.nix
+++ b/pkgs/servers/gemini/stargazer/default.nix
@@ -1,10 +1,8 @@
 { lib
-, stdenv
 , fetchFromSourcehut
 , rustPlatform
 , installShellFiles
 , scdoc
-, Security
 , nixosTests
 , nix-update-script
 }:
@@ -29,8 +27,6 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ installShellFiles scdoc ];
 
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-
   postInstall = ''
     scdoc < doc/stargazer.scd  > stargazer.1
     scdoc < doc/stargazer-ini.scd  > stargazer.ini.5
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4eccb58633ab..8cebad838ef1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1088,9 +1088,7 @@ with pkgs;
     jdk = jdk8;
   };
 
-  stargazer = callPackage ../servers/gemini/stargazer {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  stargazer = callPackage ../servers/gemini/stargazer { };
 
   supermin = callPackage ../tools/virtualization/supermin {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
