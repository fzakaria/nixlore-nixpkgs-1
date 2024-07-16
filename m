From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] oscanner: init at 1.0.6
Date: Tue, 16 Jul 2024 05:08:17 +0000
Message-ID: <327560.patch.3b9276bd1813@nixpkgs.nixlore.dev>
In-Reply-To: <327560@nixpkgs.nixlore.dev>
References: <327560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327560/commits/3b9276bd181382df8faaf8e3c5d5ff11a854be1b
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscanner/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/os/oscanner/package.nix

diff --git a/pkgs/by-name/os/oscanner/package.nix b/pkgs/by-name/os/oscanner/package.nix
new file mode 100644
index 000000000000..65bbd44011f7
--- /dev/null
+++ b/pkgs/by-name/os/oscanner/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, makeBinaryWrapper
+, jre
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "oscanner";
+  version = "1.0.6";
+
+  src = fetchFromGitLab {
+    group = "kalilinux";
+    owner = "packages";
+    repo = "oscanner";
+    rev = "upstream/${finalAttrs.version}";
+    hash = "sha256-7/+/W6HsCaopHwCHEftwBUGNoZ+iDX+6WQLnBNFE6B4=";
+  };
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share
+    PREFIX="$out/share/oscanner"
+    cp -r . $PREFIX
+    makeWrapper $PREFIX/oscanner.sh $out/bin/oscanner \
+      --chdir $PREFIX \
+      --prefix PATH : "${lib.makeBinPath [ jre ]}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Oracle assessment framework developed in Java";
+    # Original homepage is offline http://www.cqure.net/wp/tools/database/oscanner/
+    homepage = "https://www.kali.org/tools/oscanner/";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "oscanner";
+    maintainers = with lib.maintainers; [ emilytrau ];
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+  };
+})
