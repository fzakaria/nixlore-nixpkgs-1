From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpng12: fix clang-19 build
Date: Sat, 07 Dec 2024 04:42:00 +0000
Message-ID: <362685.patch.189fe2b6acbb@nixpkgs.nixlore.dev>
In-Reply-To: <362685@nixpkgs.nixlore.dev>
References: <362685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362685/commits/189fe2b6acbbe2d41281079c6c8d9b2bf415ddfd
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clang-19 defines TARGET_OS_MACOS which results in libpng erroneously
trying to include `fp.h` rather than `math.h`.
---
 pkgs/development/libraries/libpng/12.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libpng/12.nix b/pkgs/development/libraries/libpng/12.nix
index 9792447bcc88..46fe96aa0777 100644
--- a/pkgs/development/libraries/libpng/12.nix
+++ b/pkgs/development/libraries/libpng/12.nix
@@ -13,6 +13,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1izw9ybm27llk8531w6h4jp4rk2rxy2s9vil16nwik5dp0amyqxl";
   };
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace pngconf.h --replace-fail '<fp.h>' '<math.h>'
+  '';
+
   outputs = [ "out" "dev" "man" ];
 
   propagatedBuildInputs = [ zlib ];
