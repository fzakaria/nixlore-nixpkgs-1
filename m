From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] spectrwm: use `sourceRoot`
Date: Sun, 01 Jun 2025 08:02:40 +0000
Message-ID: <412860.patch.3900ae5556cd@nixpkgs.nixlore.dev>
In-Reply-To: <412860@nixpkgs.nixlore.dev>
References: <412860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412860/commits/3900ae5556cd7dd4e9bf6f864847b7fa1208093b
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spectrwm/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/spectrwm/package.nix b/pkgs/by-name/sp/spectrwm/package.nix
index 2c3754216d4b..88129f8bb349 100644
--- a/pkgs/by-name/sp/spectrwm/package.nix
+++ b/pkgs/by-name/sp/spectrwm/package.nix
@@ -36,11 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libbsd
   ];
 
-  prePatch =
-    let
-      subdir = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
-    in
-    "cd ${subdir}";
+  sourceRoot = finalAttrs.src.name + (if stdenv.hostPlatform.isDarwin then "/osx" else "/linux");
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
