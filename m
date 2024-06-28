From: "chairbender" <chairbender@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swap-keys: init at 1.0.0
Date: Fri, 28 Jun 2024 02:49:54 +0000
Message-ID: <323070.patch.0e22feba9dce@nixpkgs.nixlore.dev>
In-Reply-To: <323070@nixpkgs.nixlore.dev>
References: <323070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323070/commits/0e22feba9dce29f3b25b066fe8ebece47b665473
X-GitHub-Login: chairbender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interception-tools/swap-keys.nix          | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/interception-tools/swap-keys.nix

diff --git a/pkgs/tools/inputmethods/interception-tools/swap-keys.nix b/pkgs/tools/inputmethods/interception-tools/swap-keys.nix
new file mode 100644
index 000000000000..c507edd3e421
--- /dev/null
+++ b/pkgs/tools/inputmethods/interception-tools/swap-keys.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libevdev,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swap-keys";
+  version = "v1.0";
+
+  src = fetchFromGitHub {
+    owner = "amfranz";
+    repo = "swap-keys";
+    rev = finalAttrs.version;
+    hash = "sha256-fAFlcxJlsc1kITxCaSMH8Fi2AXlgK8EHayoWWN1hC70=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [ libevdev ];
+
+  meta = {
+    homepage = "https://github.com/amfranz/swap-keys";
+    description = "Swap arbitrary pairs of keys";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chairbender ];
+    platforms = lib.platforms.linux;
+    mainProgram = "swap-keys";
+  };
+})
