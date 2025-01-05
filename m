From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttl2c: init at 1.0.1
Date: Sun, 05 Jan 2025 19:14:43 +0000
Message-ID: <371222.patch.1b86829256bf@nixpkgs.nixlore.dev>
In-Reply-To: <371222@nixpkgs.nixlore.dev>
References: <371222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371222/commits/1b86829256bf2922ac9db5bc048f34a975c238f3
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttl2c/package.nix | 54 +++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/tt/ttl2c/package.nix

diff --git a/pkgs/by-name/tt/ttl2c/package.nix b/pkgs/by-name/tt/ttl2c/package.nix
new file mode 100644
index 000000000000..1fe484a48645
--- /dev/null
+++ b/pkgs/by-name/tt/ttl2c/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  lv2,
+  python3,
+  wafHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ttl2c";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "lvtk";
+    repo = "ttl2c";
+    rev = "b64e425f38399a0d18d1252694d6d6980c800841";
+    hash = "sha256-Vy3UoMnr9SIMw0pZfyuLjDHf/Gzgn5g3V0fGTIypQyM=";
+  };
+
+  # remove outdated vendored waf
+  postPatch = ''
+    rm waf
+  '';
+
+  nativeBuildInputs = [
+    python3
+    wafHook
+  ];
+
+  buildInputs = [
+    boost
+    lv2
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "C header generator for LV2 plugins";
+    mainProgram = "ttl2c";
+    homepage = "https://lvtk.org/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      bot-wxt1221
+      fliegendewurst
+    ];
+    platforms = lib.platforms.unix;
+    badPlatforms = [
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+})
