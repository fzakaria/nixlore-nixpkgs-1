From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcs: 5.20.3 -> 5.20.4
Date: Sun, 07 Jan 2024 01:47:59 +0000
Message-ID: <279271.patch.6eed92e64995@nixpkgs.nixlore.dev>
In-Reply-To: <279271@nixpkgs.nixlore.dev>
References: <279271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279271/commits/6eed92e649952392bcc5f4b1b7daef1067287473
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcs/package.nix | 29 +++++++++++++++++++++--------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index 43165e5cd61b..3ded7802d674 100644
--- a/pkgs/by-name/gc/gcs/package.nix
+++ b/pkgs/by-name/gc/gcs/package.nix
@@ -13,21 +13,28 @@
 , mupdf
 , fontconfig
 , freetype
+, stdenv
+, darwin
 , nix-update-script
 }:
 
 buildGoModule rec {
   pname = "gcs";
-  version = "5.20.3";
+  version = "5.20.4";
 
   src = fetchFromGitHub {
     owner = "richardwilkes";
     repo = "gcs";
     rev = "v${version}";
-    hash = "sha256-BdoKyK+V/lMp27CorUWjilZDZzFiv9z7kyq3wWVehzk=";
+    hash = "sha256-aoU2wRz2XB6+3e6am/dLjRbcDmWTjtDtTBwc6c4n3DE=";
   };
 
-  vendorHash = "sha256-Y5iyOMOtfGnJjxv2qLIOAMJmv6eqBsIFe870SyX/jtA=";
+  modPostBuild = ''
+    chmod +w vendor/github.com/richardwilkes/pdf
+    sed -i 's|-lmupdf[^ ]* |-lmupdf |g' vendor/github.com/richardwilkes/pdf/pdf.go
+  '';
+
+  vendorHash = "sha256-ee6qvwnUXtsBcovPOORfVpdndICtIUYe4GrP52V/P3k=";
 
   nativeBuildInputs = [ pkg-config moreutils ];
 
@@ -42,17 +49,21 @@ buildGoModule rec {
     mupdf
     fontconfig
     freetype
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk_11_0.frameworks.Carbon
+    darwin.apple_sdk_11_0.frameworks.Cocoa
+    darwin.apple_sdk_11_0.frameworks.Kernel
   ];
 
-  preBuild = ''
-    chmod +w vendor/github.com/richardwilkes/pdf
-    sed -i 's|-lmupdf[^ ]* |-lmupdf |g' vendor/github.com/richardwilkes/pdf/pdf.go
-  '';
-
   # flags are based on https://github.com/richardwilkes/gcs/blob/master/build.sh
   flags = [ "-a -trimpath" ];
   ldflags = [ "-s" "-w" "-X github.com/richardwilkes/toolbox/cmdline.AppVersion=${version}" ];
 
+  # Workaround for https://github.com/NixOS/nixpkgs/issues/166205
+  env = lib.optionalAttrs (stdenv.cc.libcxx != null) {
+    NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";
+  };
+
   installPhase = ''
     runHook preInstall
     install -Dm755 $GOPATH/bin/gcs -t $out/bin
@@ -69,5 +80,7 @@ buildGoModule rec {
     mainProgram = "gcs";
     maintainers = with lib.maintainers; [ tomasajt ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    # incompatible vendor/github.com/richardwilkes/unison/internal/skia/libskia_linux.a
+    broken = stdenv.isLinux && stdenv.isAarch64;
   };
 }
