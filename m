From: "Congee" <congeec@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] some-sass-language-server: init at 2.1.2
Date: Tue, 22 Apr 2025 18:45:04 +0000
Message-ID: <400904.patch.3983e23beb3a@nixpkgs.nixlore.dev>
In-Reply-To: <400904@nixpkgs.nixlore.dev>
References: <400904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400904/commits/3983e23beb3a5d4082240add93dea65d94dbb7f3
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/some-sass-language-server/package.nix  | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/so/some-sass-language-server/package.nix

diff --git a/pkgs/by-name/so/some-sass-language-server/package.nix b/pkgs/by-name/so/some-sass-language-server/package.nix
new file mode 100644
index 000000000000..ab603c216a29
--- /dev/null
+++ b/pkgs/by-name/so/some-sass-language-server/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  versionCheckHook,
+  nodejs,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "some-sass-language-server";
+  version = "2.1.2";
+
+  src = fetchurl {
+    url = "https://registry.npmjs.org/some-sass-language-server/-/some-sass-language-server-${version}.tgz";
+    hash = "sha256-UE69XO0EGle4ubPTBPv5smiNLZvWzKm+BtHSs+KEtvM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    mv bin dist package.json $out/
+
+    runHook postInstall
+  '';
+
+  buildInputs = [ nodejs ];
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Language server with improved support for SCSS, Sass indented and SassDoc";
+    homepage = "https://github.com/wkillerud/some-sass/tree/main/packages/language-server";
+    changelog = "https://github.com/wkillerud/some-sass/releases/tag/some-sass-language-server@${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ congee ];
+    mainProgram = "some-sass-language-server";
+  };
+}
