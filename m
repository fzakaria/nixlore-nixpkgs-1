From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oci2git: init at 0.1.4
Date: Wed, 07 May 2025 18:41:22 +0000
Message-ID: <405014.patch.506a3ffeedf7@nixpkgs.nixlore.dev>
In-Reply-To: <405014@nixpkgs.nixlore.dev>
References: <405014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405014/commits/506a3ffeedf7907b8e7c4b7d9c98614878aadd58
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/oc/oci2git/package.nix

Co-authored-by: awwpotato <awwpotato@voidq.com>
---
 pkgs/by-name/oc/oci2git/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/oc/oci2git/package.nix

diff --git a/pkgs/by-name/oc/oci2git/package.nix b/pkgs/by-name/oc/oci2git/package.nix
new file mode 100644
index 000000000000..98591d2d1292
--- /dev/null
+++ b/pkgs/by-name/oc/oci2git/package.nix
@@ -0,0 +1,46 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oci2git";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "Virviil";
+    repo = "oci2git";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vz4OqRg7CYliAswQWtzEWUb7Z10fwxDhYrvQ3q4ZtPA=";
+  };
+
+  cargoHash = "sha256-Aj93f+L4h1FxHpWehD11sTPXTFsg2B9rJ96mSJ/VVQ4=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Introspecting Docker images as easy as using Git";
+    homepage = "https://github.com/Virviil/oci2git";
+    changelog = "https://github.com/Virviil/oci2git/releases/tag/v${finalAttrs.version}";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.kpbaks ];
+    mainProgram = "oci2git";
+    platforms = lib.platforms.all;
+  };
+})
