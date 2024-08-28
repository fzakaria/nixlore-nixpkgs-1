From: "Bot_wxt1221" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-restart: init at 0.2.0
Date: Wed, 28 Aug 2024 07:55:05 +0000
Message-ID: <337887.patch.9a2f97a16b2a@nixpkgs.nixlore.dev>
In-Reply-To: <337887@nixpkgs.nixlore.dev>
References: <337887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337887/commits/9a2f97a16b2a3843add5086c567b07457fec277f
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-restart/package.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/wl/wl-restart/package.nix

diff --git a/pkgs/by-name/wl/wl-restart/package.nix b/pkgs/by-name/wl/wl-restart/package.nix
new file mode 100644
index 000000000000..7639d144eb33
--- /dev/null
+++ b/pkgs/by-name/wl/wl-restart/package.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  scdoc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wl-restart";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Ferdi265";
+    repo = "wl-restart";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-pMsYLU9pjN2cgz7FxJJwkDHKJt1mIAuagJSBjrPUMAM=";
+  };
+
+  cmakeFlags = [ (lib.cmakeBool "INSTALL_DOCUMENTATION" true) ];
+
+  nativeBuildInputs = [
+    scdoc
+    cmake
+  ];
+
+  meta = {
+    description = "Simple tool that restarts your compositor when it crashes";
+    homepage = "https://github.com/Ferdi265/wl-restart";
+    changelog = "https://github.com/Ferdi265/wl-restart/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "wl-restart";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = lib.platforms.linux;
+  };
+})
