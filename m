From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdfpc: add update script
Date: Sat, 12 Apr 2025 06:52:23 +0000
Message-ID: <398076.patch.911cb8b7a735@nixpkgs.nixlore.dev>
In-Reply-To: <398076@nixpkgs.nixlore.dev>
References: <398076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398076/commits/911cb8b7a735f5cef1c47a316cf7f5c3488e51e3
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdfpc/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/pdfpc/default.nix b/pkgs/applications/misc/pdfpc/default.nix
index 8defab142758..67c6052585ce 100644
--- a/pkgs/applications/misc/pdfpc/default.nix
+++ b/pkgs/applications/misc/pdfpc/default.nix
@@ -19,7 +19,7 @@
   webkitgtk_4_1,
   discount,
   json-glib,
-  fetchpatch,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -59,6 +59,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = lib.optional stdenv.hostPlatform.isDarwin (lib.cmakeBool "MOVIES" false);
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Presenter console with multi-monitor support for PDF files";
     mainProgram = "pdfpc";
