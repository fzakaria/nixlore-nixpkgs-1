From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qrtool: add `nix-update-script`
Date: Sat, 16 Dec 2023 19:49:35 +0000
Message-ID: <274806.patch.370ccf898a28@nixpkgs.nixlore.dev>
In-Reply-To: <274806@nixpkgs.nixlore.dev>
References: <274806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274806/commits/370ccf898a283b0d47d56a87b89a56662cdae427
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See [the documentation for more](https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript).
---
 pkgs/by-name/qr/qrtool/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
index 6c9bd6982fd4..e6a9b8847cca 100644
--- a/pkgs/by-name/qr/qrtool/package.nix
+++ b/pkgs/by-name/qr/qrtool/package.nix
@@ -4,6 +4,7 @@
 , rustPlatform
 , asciidoctor
 , installShellFiles
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,6 +32,8 @@ rustPlatform.buildRustPackage rec {
       --zsh <($out/bin/qrtool --generate-completion zsh)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     maintainers = with maintainers; [ philiptaron ];
     description = "A utility for encoding and decoding QR code images";
