From: "savalet" <savinien.petitjean@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scom: init at 1.0
Date: Fri, 30 May 2025 11:16:22 +0000
Message-ID: <412311.patch.a953086c649a@nixpkgs.nixlore.dev>
In-Reply-To: <412311@nixpkgs.nixlore.dev>
References: <412311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412311/commits/a953086c649a29e612d830ef248da373c683572b
X-GitHub-Login: savalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix format

Use finalAttrs instead of rec

Remove postInstall phase
---
 pkgs/by-name/sc/scom/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/sc/scom/package.nix

diff --git a/pkgs/by-name/sc/scom/package.nix b/pkgs/by-name/sc/scom/package.nix
new file mode 100644
index 000000000000..c7e2f9821d5b
--- /dev/null
+++ b/pkgs/by-name/sc/scom/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finaAttrs: {
+  pname = "scom";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "crash-systems";
+    repo = "scom";
+    tag = finaAttrs.version;
+    hash = "sha256-z/y4SB0R3nxiBGAWLGBsRH0tncDuBxpjy6NGG8ZbIPw=";
+  };
+
+  enableParallelBuilding = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "Minimal serial communication tool";
+    homepage = "https://github.com/crash-systems/scom";
+    mainProgram = "scom";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ savalet ];
+    platforms = lib.platforms.unix;
+  };
+})
