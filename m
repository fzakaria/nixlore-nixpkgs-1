From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _7z2hashcat: renamed from '7z2hashcat'
Date: Wed, 27 Nov 2024 08:08:49 +0000
Message-ID: <359525.patch.e906b8b4a8cd@nixpkgs.nixlore.dev>
In-Reply-To: <359525@nixpkgs.nixlore.dev>
References: <359525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359525/commits/e906b8b4a8cd3aae7ad32e6686832fb0a1575a25
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/7z/7z2hashcat/package.nix  | 48 -------------------------
 pkgs/by-name/_7/_7z2hashcat/package.nix | 48 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 49 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/7z/7z2hashcat/package.nix
 create mode 100644 pkgs/by-name/_7/_7z2hashcat/package.nix

diff --git a/pkgs/by-name/7z/7z2hashcat/package.nix b/pkgs/by-name/7z/7z2hashcat/package.nix
deleted file mode 100644
index 7e9bfd670850..000000000000
--- a/pkgs/by-name/7z/7z2hashcat/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  perl,
-  perlPackages,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "7z2hashcat";
-  version = "2.0";
-
-  src = fetchFromGitHub {
-    owner = "philsmd";
-    repo = "7z2hashcat";
-    rev = finalAttrs.version;
-    hash = "sha256-BmpO2VLcuUtQaN4qmLm0YQEfK5iE+2hw4k6uBbwcFS4=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  buildInputs = [
-    perl
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D 7z2hashcat.pl $out/bin/7z2hashcat
-    wrapProgram $out/bin/7z2hashcat \
-      --set PERL5LIB "${perlPackages.makePerlPath [ perlPackages.CompressRawLzma ]}" \
-
-    runHook postInstall
-  '';
-
-  meta = {
-    changelog = "https://github.com/philsmd/7z2hashcat/releases/tag/${finalAttrs.version}";
-    description = "Extract hashcat hashes from password-protected .7z archives (and .sfx files)";
-    homepage = "https://github.com/philsmd/7z2hashcat";
-    license = lib.licenses.publicDomain;
-    mainProgram = "7z2hashcat";
-    maintainers = with lib.maintainers; [ emilytrau ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/_7/_7z2hashcat/package.nix b/pkgs/by-name/_7/_7z2hashcat/package.nix
new file mode 100644
index 000000000000..7e9bfd670850
--- /dev/null
+++ b/pkgs/by-name/_7/_7z2hashcat/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  perl,
+  perlPackages,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "7z2hashcat";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "philsmd";
+    repo = "7z2hashcat";
+    rev = finalAttrs.version;
+    hash = "sha256-BmpO2VLcuUtQaN4qmLm0YQEfK5iE+2hw4k6uBbwcFS4=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    perl
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D 7z2hashcat.pl $out/bin/7z2hashcat
+    wrapProgram $out/bin/7z2hashcat \
+      --set PERL5LIB "${perlPackages.makePerlPath [ perlPackages.CompressRawLzma ]}" \
+
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/philsmd/7z2hashcat/releases/tag/${finalAttrs.version}";
+    description = "Extract hashcat hashes from password-protected .7z archives (and .sfx files)";
+    homepage = "https://github.com/philsmd/7z2hashcat";
+    license = lib.licenses.publicDomain;
+    mainProgram = "7z2hashcat";
+    maintainers = with lib.maintainers; [ emilytrau ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 56a4fcbcd822..e4ff2d475eeb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -62,6 +62,7 @@ mapAliases {
 
   ### _ ###
   _1password = lib.warn "_1password has been renamed to _1password-cli to better follow upstream name usage" _1password-cli; # Added 2024-10-24
+  "7z2hashcat" = throw "'7z2hashcat' has been renamed to '_7z2hashcat' as the former isn't a valid variable name."; # Added 2024-11-27
 
   ### A ###
 
