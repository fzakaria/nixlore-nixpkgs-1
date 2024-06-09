From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u-config: init at 0.33.1
Date: Sun, 09 Jun 2024 07:01:51 +0000
Message-ID: <318459.patch.81bc42c9b801@nixpkgs.nixlore.dev>
In-Reply-To: <318459@nixpkgs.nixlore.dev>
References: <318459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318459/commits/81bc42c9b8010726dd5bbb05a90534b6edce4f16
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-config/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/u-/u-config/package.nix

diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
new file mode 100644
index 000000000000..deeba46483b5
--- /dev/null
+++ b/pkgs/by-name/u-/u-config/package.nix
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
+    rev = "refs/tags/v${finalAttrs.version}";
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
