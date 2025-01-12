From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nyan: init at 0.3.1
Date: Sun, 12 Jan 2025 23:18:10 +0000
Message-ID: <373312.patch.62de26dd8832@nixpkgs.nixlore.dev>
In-Reply-To: <373312@nixpkgs.nixlore.dev>
References: <373312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373312/commits/62de26dd8832368dd6397e24723920b5688132c8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ny/nyan/package.nix | 51 ++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ny/nyan/package.nix

diff --git a/pkgs/by-name/ny/nyan/package.nix b/pkgs/by-name/ny/nyan/package.nix
new file mode 100644
index 000000000000..be3b8891c96a
--- /dev/null
+++ b/pkgs/by-name/ny/nyan/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  clang,
+  cmake,
+  flex,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nyan";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "SFTtech";
+    repo = "nyan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BtvMZaQutcPqTSCN5gxYUU3CQTyCns1ldkcnjwJOFa8=";
+  };
+
+  nativeBuildInputs = [
+    clang
+    cmake
+  ];
+
+  buildInputs = [
+    flex
+  ];
+
+  nativeInstallCheckHooks = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/nyancat";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Typesafe hierarchical key-value database";
+    homepage = "https://openage.sft.mx";
+    changelog = "https://github.com/SFTtech/nyan/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "nyancat";
+  };
+})
