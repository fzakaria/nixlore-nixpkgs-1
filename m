From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] u-config: rename to u-config-unwrapped
Date: Wed, 20 Nov 2024 20:12:01 +0000
Message-ID: <357648.patch.b932c3e202db@nixpkgs.nixlore.dev>
In-Reply-To: <357648@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648/commits/b932c3e202db108762289ca000ab87daae38afa5
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/u-/u-config-unwrapped/package.nix | 43 +++++++++++++++++++
 pkgs/by-name/u-/u-config/package.nix          | 43 -------------------
 2 files changed, 43 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/u-/u-config-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/u-/u-config/package.nix

diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
new file mode 100644
index 000000000000..578c2990cda2
--- /dev/null
+++ b/pkgs/by-name/u-/u-config-unwrapped/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "u-config";
+  version = "0.33.1";
+
+  src = fetchFromGitHub {
+    owner = "skeeto";
+    repo = "u-config";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r1zcXKLqw/gK+9k3SX7OCBaZhvV2ya5VC9O3h+WdkyY=";
+  };
+
+  makeFlags = [
+    "CROSS=${stdenv.cc.targetPrefix}"
+    "CC=${lib.getExe stdenv.cc}"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildFlags = [ "pkg-config" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 pkg-config -t $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Smaller, simpler, portable pkg-config clone";
+    homepage = "https://github.com/skeeto/u-config";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
deleted file mode 100644
index 578c2990cda2..000000000000
--- a/pkgs/by-name/u-/u-config/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "u-config";
-  version = "0.33.1";
-
-  src = fetchFromGitHub {
-    owner = "skeeto";
-    repo = "u-config";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-r1zcXKLqw/gK+9k3SX7OCBaZhvV2ya5VC9O3h+WdkyY=";
-  };
-
-  makeFlags = [
-    "CROSS=${stdenv.cc.targetPrefix}"
-    "CC=${lib.getExe stdenv.cc}"
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildFlags = [ "pkg-config" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 pkg-config -t $out/bin
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Smaller, simpler, portable pkg-config clone";
-    homepage = "https://github.com/skeeto/u-config";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ sigmanificient ];
-    platforms = lib.platforms.all;
-  };
-})
