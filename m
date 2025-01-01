From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] homer: add nix-update-script
Date: Wed, 01 Jan 2025 17:13:07 +0000
Message-ID: <370004.patch.aa1a7cc873d1@nixpkgs.nixlore.dev>
In-Reply-To: <370004@nixpkgs.nixlore.dev>
References: <370004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370004/commits/aa1a7cc873d18d83e2b8245c76b8909fa53aa25d
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For automated updates in the future.

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/ho/homer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
index 38c31aa492b2..b97ffb1678c9 100644
--- a/pkgs/by-name/ho/homer/package.nix
+++ b/pkgs/by-name/ho/homer/package.nix
@@ -5,6 +5,7 @@
   pnpm,
   nodejs,
   dart-sass,
+  nix-update-script,
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "homer";
@@ -53,6 +54,8 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "A very simple static homepage for your server.";
     homepage = "https://homer-demo.netlify.app/";
