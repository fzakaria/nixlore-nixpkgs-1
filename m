From: "Mahyar Mirrashed" <mah.mirr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdd: 0.2.0 -> 0.4.3
Date: Thu, 03 Jul 2025 17:01:17 +0000
Message-ID: <422148.patch.f508bb0f9f23@nixpkgs.nixlore.dev>
In-Reply-To: <422148@nixpkgs.nixlore.dev>
References: <422148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422148/commits/f508bb0f9f23cddea011bce189130d76050e9e70
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jd/jdd/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/jd/jdd/package.nix b/pkgs/by-name/jd/jdd/package.nix
index 91578316bfee..3b46cde42d43 100644
--- a/pkgs/by-name/jd/jdd/package.nix
+++ b/pkgs/by-name/jd/jdd/package.nix
@@ -7,18 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "jdd";
-  version = "0.2.0";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "mahyarmirrashed";
     repo = "jdd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uyccIqQL3uZaq0t/tEZbSf67Hr6KxcGCljE33GTs/fI=";
+    hash = "sha256-7iHoLv3DeqjXvcB7Nih+TMKwWYuausIP2Nhv00pfz0A=";
   };
 
-  vendorHash = "sha256-MBj2z+C9wMPhLMf5pA8RCycLK+cqsaGlYF8t7rGk+jU=";
-
-  subPackages = [ "cmd/daemon" ];
+  vendorHash = "sha256-qwrmiVvmsi1uxHVIKuoMBPUK/Y5aYdUR3fUa5tOpNRY=";
 
   ldflags = [ "-X=main.version=${finalAttrs.version}" ];
 
@@ -26,10 +24,6 @@ buildGoModule (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
-  postInstall = ''
-    install -Dm755 $out/bin/daemon $out/bin/jdd
-  '';
-
   meta = {
     description = "Johnny Decimal daemon for automatically organizing files into the correct drawer using their filename";
     homepage = "https://github.com/mahyarmirrashed/jdd";
