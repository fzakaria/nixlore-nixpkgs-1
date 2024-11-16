From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 7z2hashcat: init at 2.0
Date: Sat, 16 Nov 2024 03:39:03 +0000
Message-ID: <356347.patch.850c40d402bd@nixpkgs.nixlore.dev>
In-Reply-To: <356347@nixpkgs.nixlore.dev>
References: <356347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356347/commits/850c40d402bd292899dcd08852ea2bd993f628e3
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/7z/7z2hashcat/package.nix | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/7z/7z2hashcat/package.nix

diff --git a/pkgs/by-name/7z/7z2hashcat/package.nix b/pkgs/by-name/7z/7z2hashcat/package.nix
new file mode 100644
index 000000000000..7e9bfd670850
--- /dev/null
+++ b/pkgs/by-name/7z/7z2hashcat/package.nix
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
