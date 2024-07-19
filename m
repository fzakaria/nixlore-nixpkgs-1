From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rs-tftpd: build client binary
Date: Fri, 19 Jul 2024 13:08:34 +0000
Message-ID: <328435.patch.38559221c68a@nixpkgs.nixlore.dev>
In-Reply-To: <328435@nixpkgs.nixlore.dev>
References: <328435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328435/commits/38559221c68a43bb4cde74508903cf349d1d4616
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

introduced in 0.3.0
---
 pkgs/by-name/rs/rs-tftpd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rs/rs-tftpd/package.nix b/pkgs/by-name/rs/rs-tftpd/package.nix
index b9b04d7b3afd..ec6c62e96e36 100644
--- a/pkgs/by-name/rs/rs-tftpd/package.nix
+++ b/pkgs/by-name/rs/rs-tftpd/package.nix
@@ -17,6 +17,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-uBVDH7YYSuFv0r5T2+EAoL02ta+1hjaza/Ilu+a+k0k=";
 
+  buildFeatures = [ "client" ];
+
   passthru.updateScript = nix-update-script {};
 
   meta = with lib; {
