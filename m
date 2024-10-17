From: "miyu" <tommybice1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixedit: init at 1.0.0
Date: Thu, 17 Oct 2024 00:13:26 +0000
Message-ID: <349169.patch.a9a711cca00a@nixpkgs.nixlore.dev>
In-Reply-To: <349169@nixpkgs.nixlore.dev>
References: <349169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349169/commits/a9a711cca00ac41a8ce667ede7dedd2b92c5f136
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixedit/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
index c961b08f1320..3cc033eceae5 100644
--- a/pkgs/by-name/ni/nixedit/package.nix
+++ b/pkgs/by-name/ni/nixedit/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
+    runHook reInstall
+
     mkdir -p $out/bin
 
     # Move the script
@@ -48,12 +50,14 @@ stdenv.mkDerivation (finalAttrs: {
     # Ensure it is executable
     chmod +x $out/bin/nixedit
 
-    # Wrap nixedit to include the necessary dependencies in PATH
-    wrapProgram $out/bin/nixedit --prefix PATH : \
-      "${lib.makeBinPath finalAttrs.buildInputs}"
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/nixedit \
+      --prefix PATH : "${lib.makeBinPath finalAttrs.buildInputs}"
   '';
 
-  doInstallCheck = true;
   installCheckPhase = ''
     if ! uname -a | grep "NixOS" > /dev/null; then
       echo "This package can only be installed on NixOS."
@@ -69,5 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl3;
     mainProgram = "nixedit";
     maintainers = [ maintainers.miyu ];
+    platforms = lib.platforms.linux;
   };
 })
