From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vale-ls: Add framework dependency for darwin
Date: Mon, 15 Apr 2024 21:23:07 +0000
Message-ID: <304375.patch.660c517c2d7a@nixpkgs.nixlore.dev>
In-Reply-To: <304375@nixpkgs.nixlore.dev>
References: <304375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304375/commits/660c517c2d7a4f293c8c4c4f6e72198080f6c756
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale-ls/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vale-ls/package.nix b/pkgs/by-name/va/vale-ls/package.nix
index 2837402528bd..b79f94c7627c 100644
--- a/pkgs/by-name/va/vale-ls/package.nix
+++ b/pkgs/by-name/va/vale-ls/package.nix
@@ -5,6 +5,7 @@
 , rustPlatform
 , pkg-config
 , openssl
+, darwin
 , vale
 }:
 
@@ -25,7 +26,11 @@ rustPlatform.buildRustPackage {
     makeWrapper
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    SystemConfiguration
+  ]);
 
   checkFlags = [
     # The following tests are reaching to the network.
@@ -38,7 +43,7 @@ rustPlatform.buildRustPackage {
 
   env.OPENSSL_NO_VENDOR = true;
 
-  cargoHash = "sha256-JDsveGMQaDLFOba6oKYdm14IYDUf4+FIG4dPm09zWog=";
+  cargoHash = "sha256-ifKdSTmVWfDZF5Kn9b5JpzDxa160oRTfzjvxeL9POBg=";
 
   postInstall = ''
     wrapProgram $out/bin/vale-ls \
@@ -51,7 +56,6 @@ rustPlatform.buildRustPackage {
     license = licenses.mit;
     mainProgram = "vale-ls";
     maintainers = with maintainers; [ foo-dogsquared jansol ];
-    platforms = platforms.unix;
   };
 }
 
