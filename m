From: "Jaakko Paju" <36770267+JPaju@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlrc: fix build on darwin
Date: Tue, 06 Aug 2024 21:35:15 +0000
Message-ID: <332836.patch.9169f083ac1a@nixpkgs.nixlore.dev>
In-Reply-To: <332836@nixpkgs.nixlore.dev>
References: <332836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332836/commits/9169f083ac1a6331ada1142a447de4f19804deb1
X-GitHub-Login: jpaju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlrc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tl/tlrc/package.nix b/pkgs/by-name/tl/tlrc/package.nix
index 4faeff53e378..8ee646d890cb 100644
--- a/pkgs/by-name/tl/tlrc/package.nix
+++ b/pkgs/by-name/tl/tlrc/package.nix
@@ -1,4 +1,6 @@
 { lib
+, stdenv
+, darwin
 , fetchFromGitHub
 , rustPlatform
 , installShellFiles
@@ -17,6 +19,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-9MnYSmMhLn31aHwooo8W/1Rp7N5P6Tar7Ft2iXRVnh0=";
 
+  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
