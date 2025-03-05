From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] find-billy: 1.0.12 -> 1.0.13
Date: Wed, 05 Mar 2025 20:46:11 +0000
Message-ID: <387399.patch.a677716007ed@nixpkgs.nixlore.dev>
In-Reply-To: <387399@nixpkgs.nixlore.dev>
References: <387399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387399/commits/a677716007ed93a5a07f1ad288caddce813734a7
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/find-billy/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/find-billy/package.nix b/pkgs/by-name/fi/find-billy/package.nix
index 8cb0c2d78637..ec9fda78e7d2 100644
--- a/pkgs/by-name/fi/find-billy/package.nix
+++ b/pkgs/by-name/fi/find-billy/package.nix
@@ -7,18 +7,19 @@
   just,
   inkscape,
   imagemagick,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "find-billy";
-  version = "1.0.12";
+  version = "1.0.13";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "annaaurora";
     repo = "Find-Billy";
     rev = "v${version}";
-    hash = "sha256-A8pfkL000pl9ymQCHphb6HFip+Wah4k9Tc/8ruuHQlw=";
+    hash = "sha256-VpQpAODasJpHLU1UQ3NoVnrO+tvwdMNpPDNkg/NDM+4=";
   };
 
   strictDeps = true;
@@ -66,6 +67,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "2 dimensional Pixel Art Jump & Run";
     homepage = "https://codeberg.org/annaaurora/Find-Billy";
