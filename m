From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boogie: refactor
Date: Tue, 01 Apr 2025 15:28:45 +0000
Message-ID: <395211.patch.95fb53883a77@nixpkgs.nixlore.dev>
In-Reply-To: <395211@nixpkgs.nixlore.dev>
References: <395211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395211/commits/95fb53883a77b26ca8df4bebe8d40a9d5985a159
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boogie/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bo/boogie/package.nix b/pkgs/by-name/bo/boogie/package.nix
index 667f448ce605..0cb3bf7e4539 100644
--- a/pkgs/by-name/bo/boogie/package.nix
+++ b/pkgs/by-name/bo/boogie/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   z3,
   dotnetCorePackages,
+  nix-update-script,
 }:
 
 buildDotnetModule rec {
@@ -13,7 +14,7 @@ buildDotnetModule rec {
   src = fetchFromGitHub {
     owner = "boogie-org";
     repo = "boogie";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-0YZy4TYff6iupSAwDw8qvR6vdkUh8PDXKoKARfEyEPQ=";
   };
 
@@ -42,7 +43,6 @@ buildDotnetModule rec {
 
   postFixup = ''
     ln -s "$out/bin/BoogieDriver" "$out/bin/boogie"
-    rm -f $out/bin/{Microsoft,NUnit3,System}.* "$out/bin"/*Tests
   '';
 
   doInstallCheck = true;
@@ -50,8 +50,11 @@ buildDotnetModule rec {
     $out/bin/boogie ${./install-check-file.bpl}
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Intermediate verification language";
+    changelog = "https://github.com/boogie-org/boogie/releases/tag/${src.tag}";
     homepage = "https://github.com/boogie-org/boogie";
     longDescription = ''
       Boogie is an intermediate verification language (IVL), intended as a
@@ -59,8 +62,9 @@ buildDotnetModule rec {
 
       This derivation may be used as a vim plugin to provide syntax highlighting.
     '';
-    license = licenses.mspl;
-    maintainers = [ maintainers.taktoa ];
-    platforms = with platforms; (linux ++ darwin);
+    license = lib.licenses.mspl;
+    mainProgram = "boogie";
+    maintainers = with lib.maintainers; [ taktoa ];
+    platforms = with lib.platforms; linux ++ darwin;
   };
 }
