From: "Antoine Sauzeau" <antoine.sauzeau3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dwarf2json: unstable-2021-04-15 -> 0.9.0
Date: Mon, 16 Jun 2025 18:33:19 +0000
Message-ID: <417297.patch.258db2f84143@nixpkgs.nixlore.dev>
In-Reply-To: <417297@nixpkgs.nixlore.dev>
References: <417297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417297/commits/258db2f841433a174cda69bd6bc08fd091fb5712
X-GitHub-Login: asauzeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Antoine Sauzeau <antoine.sauzeau3@gmail.com>
---
 pkgs/by-name/dw/dwarf2json/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dw/dwarf2json/package.nix b/pkgs/by-name/dw/dwarf2json/package.nix
index fce284d28862..8c6fef5fe753 100644
--- a/pkgs/by-name/dw/dwarf2json/package.nix
+++ b/pkgs/by-name/dw/dwarf2json/package.nix
@@ -2,20 +2,25 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  versionCheckHook,
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "dwarf2json";
-  version = "unstable-2021-04-15";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "volatilityfoundation";
     repo = "dwarf2json";
-    rev = "e8a1ce85dc33bf2039adc7f8a5f47f3016153720";
-    sha256 = "sha256-hnS00glAcj78mZp5as63CsEn+dcr+GNEkz8iC3KM0h0=";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-M5KKtn5kly23TwbjD5MVLzIum58exXqCFs6jxsg6oGM=";
   };
 
-  vendorHash = "sha256-tgs0l+sYdAxMHwVTew++keNpDyrHmevpmOBVIiuL+34=";
+  vendorHash = "sha256-3PnXB8AfZtgmYEPJuh0fwvG38dtngoS/lxyx3H+rvFs=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
 
   meta = with lib; {
     homepage = "https://github.com/volatilityfoundation/dwarf2json";
@@ -24,4 +29,4 @@ buildGoModule {
     maintainers = with maintainers; [ arkivm ];
     mainProgram = "dwarf2json";
   };
-}
+})
