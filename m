From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sscg: init at 3.0.5
Date: Tue, 19 Nov 2024 18:03:41 +0000
Message-ID: <357346.patch.2d0e1a2daa10@nixpkgs.nixlore.dev>
In-Reply-To: <357346@nixpkgs.nixlore.dev>
References: <357346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357346/commits/2d0e1a2daa108ff7ae5ea4f35c1aac3f9ae91294
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ss/sscg/package.nix | 56 ++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ss/sscg/package.nix

diff --git a/pkgs/by-name/ss/sscg/package.nix b/pkgs/by-name/ss/sscg/package.nix
new file mode 100644
index 000000000000..a5b388427d78
--- /dev/null
+++ b/pkgs/by-name/ss/sscg/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  versionCheckHook,
+  meson,
+  pkg-config,
+  openssl,
+  ding-libs,
+  talloc,
+  popt,
+  help2man,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sscg";
+  version = "3.0.5";
+
+  src = fetchFromGitHub {
+    owner = "sgallagher";
+    repo = "sscg";
+    tag = "sscg-${finalAttrs.version}";
+    hash = "sha256-NzS9EV7DyQzPt4mvuEMs3zKRaQnyKzLNxmeheY7WHm4=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ];
+
+  buildInputs = [
+    openssl
+    ding-libs
+    talloc
+    popt
+    help2man
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = gitUpdater { rev-prefix = "sscg-"; };
+
+  meta = {
+    description = "Simple Signed Certificate Generator";
+    homepage = "https://github.com/sgallagher/sscg";
+    changelog = "https://github.com/sgallagher/sscg/blob/sscg-${finalAttrs.version}";
+    license = [ lib.licenses.gpl3 ];
+    maintainers = [ lib.maintainers.lucasew ];
+    mainProgram = "sscg";
+  };
+})
