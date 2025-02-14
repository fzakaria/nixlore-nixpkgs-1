From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flex-ndax: provide update script
Date: Fri, 14 Feb 2025 12:04:08 +0000
Message-ID: <382025.patch.ebc5f97fc87f@nixpkgs.nixlore.dev>
In-Reply-To: <382025@nixpkgs.nixlore.dev>
References: <382025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382025/commits/ebc5f97fc87fc798d1b3a6a21e90a047aaec2ace
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flex-ndax/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/flex-ndax/package.nix b/pkgs/by-name/fl/flex-ndax/package.nix
index 29ac6022ded2..abc0e79ff7cc 100644
--- a/pkgs/by-name/fl/flex-ndax/package.nix
+++ b/pkgs/by-name/fl/flex-ndax/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   libpulseaudio,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -21,6 +22,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-05LWJm4MoJqjJaFrBZvutKlqSTGl4dSp433AfHHO6LU=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/kc2g-flex-tools/nDAX";
