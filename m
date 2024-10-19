From: "jacekpoz" <jacekpoz@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waycorner: add missing updateScript
Date: Sat, 19 Oct 2024 18:34:23 +0000
Message-ID: <349836.patch.a615e904c12a@nixpkgs.nixlore.dev>
In-Reply-To: <349836@nixpkgs.nixlore.dev>
References: <349836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349836/commits/a615e904c12a79c8439e21d6b839d9e2ee7e079b
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waycorner/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/waycorner/package.nix b/pkgs/by-name/wa/waycorner/package.nix
index 4ca5ca58b04c..6be599fbd96d 100644
--- a/pkgs/by-name/wa/waycorner/package.nix
+++ b/pkgs/by-name/wa/waycorner/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   fetchFromGitHub,
   wayland,
+  gitUpdater,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "waycorner";
@@ -30,6 +31,8 @@ rustPlatform.buildRustPackage rec {
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ wayland ]}
   '';
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "Hot corners for Wayland";
     mainProgram = "waycorner";
