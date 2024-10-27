From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zip2hashcat: init at 1.0
Date: Sun, 27 Oct 2024 04:11:24 +0000
Message-ID: <351559.patch.c387b01c7dec@nixpkgs.nixlore.dev>
In-Reply-To: <351559@nixpkgs.nixlore.dev>
References: <351559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351559/commits/c387b01c7dec0d243984051d3a43daa2d9a9a616
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zip2hashcat/package.nix | 46 +++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/zi/zip2hashcat/package.nix

diff --git a/pkgs/by-name/zi/zip2hashcat/package.nix b/pkgs/by-name/zi/zip2hashcat/package.nix
new file mode 100644
index 000000000000..1c18f21a9914
--- /dev/null
+++ b/pkgs/by-name/zi/zip2hashcat/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ...
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zip2hashcat";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "hashstation";
+    repo = "zip2hashcat";
+    # Upstream 1.0 tag has no content
+    rev = "462bd94ea30d69a0810ca9bb3d056aa0f5393d57";
+    hash = "sha256-+hbDTGSDUxA7M8gBI/TViJ2ZvheNxlonYC/aFLvgPW8=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC zip2hashcat.c -o zip2hashcat
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mv zip2hashcat $out/bin/zip2hashcat
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Processes input ZIP files into a format suitable for use with hashcat";
+    homepage = "https://github.com/hashstation/zip2hashcat";
+    license = lib.licenses.mit;
+    changelog = "https://github.com/hashstation/zip2hashcat/releases/tag/${version}";
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    mainProgram = "zip2hashcat";
+    platforms = lib.platforms.all;
+  };
+}
