From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-down-convert: init at 0.14.1
Date: Wed, 30 Apr 2025 14:35:48 +0000
Message-ID: <403072.patch.8bdcc2319db6@nixpkgs.nixlore.dev>
In-Reply-To: <403072@nixpkgs.nixlore.dev>
References: <403072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403072/commits/8bdcc2319db669fca4be321c97263b2cd82a2ee8
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openapi-down-convert/package.nix       | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/op/openapi-down-convert/package.nix

diff --git a/pkgs/by-name/op/openapi-down-convert/package.nix b/pkgs/by-name/op/openapi-down-convert/package.nix
new file mode 100644
index 000000000000..77d0cb66e054
--- /dev/null
+++ b/pkgs/by-name/op/openapi-down-convert/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  nodejs,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "openapi-down-convert";
+  version = "0.14.1";
+
+  src = fetchFromGitHub {
+    owner = "apiture";
+    repo = "openapi-down-convert";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8csxj2HfOb9agDmwNmksNaiQhRd+3D1tf0vWU2w+XWw=";
+  };
+
+  npmDepsHash = "sha256-5VgFAiphahDKz3ZhzNEdQOFxvhvDy+S/qOClqBgMzSg=";
+
+  postInstall = ''
+    find $out/lib -type f \( -name '*.ts' \) -delete
+    rm -r $out/lib/node_modules/@apiture/openapi-down-convert/node_modules/typescript
+    rm $out/lib/node_modules/@apiture/openapi-down-convert/node_modules/.bin/*
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Convert an OpenAPI 3.1.x document to OpenAPI 3.0.x format";
+    homepage = "https://github.com/apiture/openapi-down-convert";
+    changelog = "https://github.com/apiture/openapi-down-convert/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ fliegendewurst ];
+    mainProgram = "openapi-down-convert";
+  };
+})
