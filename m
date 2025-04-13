From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] html2pdf: init at 0.8.2
Date: Sun, 13 Apr 2025 14:10:24 +0000
Message-ID: <398379.patch.6f20a97e1a08@nixpkgs.nixlore.dev>
In-Reply-To: <398379@nixpkgs.nixlore.dev>
References: <398379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398379/commits/6f20a97e1a08664e86d9620629562ccad1a278cb
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/html2pdf/package.nix | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ht/html2pdf/package.nix

diff --git a/pkgs/by-name/ht/html2pdf/package.nix b/pkgs/by-name/ht/html2pdf/package.nix
new file mode 100644
index 000000000000..2e5b249857ac
--- /dev/null
+++ b/pkgs/by-name/ht/html2pdf/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  makeWrapper,
+  chromium,
+  withChromium ? (lib.meta.availableOn stdenv.hostPlatform chromium),
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "html2pdf";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "ilaborie";
+    repo = "html2pdf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Z1fb7pDjawMIhJgl4ao2VoV6zpfcGy/48Dt7JtIxgJo=";
+  };
+
+  cargoHash = "sha256-T5A2b7Qcg8dQKndaD8P5RAutBZeINOqIBUHR2VDOeo0=";
+
+  # Avoiding "rustfmt not found" error in auto_generate_cdp.
+  # ref: https://github.com/mdrokz/auto_generate_cdp/pull/8
+  env.DO_NOT_FORMAT = "true";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postInstall = lib.optionalString withChromium (
+    let
+      runtimeInputs = [
+        chromium
+      ];
+    in
+    ''
+      wrapProgram "$out/bin/html2pdf" --prefix PATH : '${lib.makeBinPath runtimeInputs}'
+    ''
+  );
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool to convert local HTML files to PDF";
+    homepage = "https://github.com/ilaborie/html2pdf";
+    changelog = "https://github.com/ilaborie/html2pdf/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
+    mainProgram = "html2pdf";
+  };
+})
