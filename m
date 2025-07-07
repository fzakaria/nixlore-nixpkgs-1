From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exomizer: init at 3.1.2
Date: Mon, 07 Jul 2025 15:27:31 +0000
Message-ID: <423236.patch.f6bb38a66fdd@nixpkgs.nixlore.dev>
In-Reply-To: <423236@nixpkgs.nixlore.dev>
References: <423236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423236/commits/f6bb38a66fdd28c4ecddb390b1053f2bc7ca173e
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/ex/exomizer/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ex/exomizer/package.nix

diff --git a/pkgs/by-name/ex/exomizer/package.nix b/pkgs/by-name/ex/exomizer/package.nix
new file mode 100644
index 000000000000..8f414ab90493
--- /dev/null
+++ b/pkgs/by-name/ex/exomizer/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromBitbucket,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "exomizer";
+  version = "3.1.2";
+
+  src = fetchFromBitbucket {
+    owner = "magli143";
+    repo = "exomizer";
+    rev = finalAttrs.version;
+    hash = "sha256-HMgj6avGKssEUJIIecu+pebF40S9h/vKA39RWw4t6RA=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  installPhase = ''
+    runHook preInstall
+    install -D exomizer exobasic -t $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Compress archives that can still be unpacked by 8-bit systems";
+    homepage = "https://bitbucket.org/magli143/exomizer/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "exomizer";
+    platforms = lib.platforms.all;
+  };
+})
