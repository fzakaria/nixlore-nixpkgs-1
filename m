From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] try: remove executable dependencies checking
Date: Sat, 17 May 2025 08:29:58 +0000
Message-ID: <407840.patch.2b71a243fd8d@nixpkgs.nixlore.dev>
In-Reply-To: <407840@nixpkgs.nixlore.dev>
References: <407840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407840/commits/2b71a243fd8da5d2a77120f408ee5676de392123
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/try/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/tr/try/package.nix b/pkgs/by-name/tr/try/package.nix
index 6194046ad4f5..87db8e54a1ac 100644
--- a/pkgs/by-name/tr/try/package.nix
+++ b/pkgs/by-name/tr/try/package.nix
@@ -8,34 +8,33 @@
   attr,
   makeWrapper,
   pandoc,
-  kmod,
+  coreutils,
   installShellFiles,
   versionCheckHook,
 }:
 stdenv.mkDerivation {
   pname = "try";
   version = "0.2.0-unstable-2025-02-25";
+
   src = fetchFromGitHub {
     owner = "binpash";
     repo = "try";
     rev = "67052d8f20725f3cdc22ffaec33f7b7c14f1eb6b";
     hash = "sha256-8mfCmqN50pRAeNTJUlRVrRQulWon4b2OL4Ug/ygBhB0=";
   };
+
+  # skip TRY_REQUIRE_PROG as it detects executable dependencies by running it
+  postPatch = ''
+    sed -i '/^AC_DEFUN(\[TRY_REQUIRE_PROG\]/,/^])$/c\AC_DEFUN([TRY_REQUIRE_PROG], [])' configure.ac
+  '';
+
   nativeBuildInputs = [
     makeWrapper
     autoreconfHook
     pandoc
-    attr
-    util-linux
-    kmod
     installShellFiles
   ];
-  # Trigger a overlay run to load the overlayfs module, required by ./configure
-  preConfigure = ''
-    mkdir lower upper work merged
-    unshare -r --mount mount -t overlay overlay -o lowerdir=lower,upperdir=upper,workdir=work merged
-    rm -rf lower upper work merged
-  '';
+
   installPhase = ''
     runHook preInstall
     install -Dt $out/bin try
@@ -43,6 +42,7 @@ stdenv.mkDerivation {
     install -Dt $out/bin utils/try-summary
     wrapProgram $out/bin/try --prefix PATH : ${
       lib.makeBinPath [
+        coreutils
         util-linux
         mergerfs
         attr
@@ -52,6 +52,7 @@ stdenv.mkDerivation {
     installShellCompletion --bash --name try.bash completions/try.bash
     runHook postInstall
   '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [
     versionCheckHook
@@ -60,6 +61,7 @@ stdenv.mkDerivation {
     export version=0.2.0
   '';
   versionCheckProgramArg = "-v";
+
   meta = with lib; {
     homepage = "https://github.com/binpash/try";
     description = "Lets you run a command and inspect its effects before changing your live system";
