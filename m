From: "mangoiv" <contact@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tela-icon-theme: don't check for broken symlinks
Date: Sat, 15 Feb 2025 11:16:02 +0000
Message-ID: <382288.patch.c5406cd723f0@nixpkgs.nixlore.dev>
In-Reply-To: <382288@nixpkgs.nixlore.dev>
References: <382288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382288/commits/c5406cd723f03df89242aa0746152485992cd371
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tela-icon-theme/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/tela-icon-theme/package.nix b/pkgs/by-name/te/tela-icon-theme/package.nix
index fbf67aef18ac..cb56109e047c 100644
--- a/pkgs/by-name/te/tela-icon-theme/package.nix
+++ b/pkgs/by-name/te/tela-icon-theme/package.nix
@@ -31,6 +31,8 @@ stdenvNoCC.mkDerivation rec {
   dontPatchELF = true;
   dontRewriteSymlinks = true;
 
+  dontCheckForBrokenSymlinks = true;
+
   installPhase = ''
     runHook preInstall
 
