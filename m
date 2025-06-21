From: "Winston R. Milling" <Winston@Milli.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msedit: init at v1.2.0
Date: Sat, 21 Jun 2025 16:39:33 +0000
Message-ID: <418791.patch.95a99f991798@nixpkgs.nixlore.dev>
In-Reply-To: <418791@nixpkgs.nixlore.dev>
References: <418791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418791/commits/95a99f9917985d528a87214587d9a2e11fa72bb4
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/microsoft/edit/releases/tag/v1.2.0
---
 pkgs/by-name/ms/msedit/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ms/msedit/package.nix

diff --git a/pkgs/by-name/ms/msedit/package.nix b/pkgs/by-name/ms/msedit/package.nix
new file mode 100644
index 000000000000..dabe47f38500
--- /dev/null
+++ b/pkgs/by-name/ms/msedit/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  icu,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  # msedit is preferred alternate naming according to upstream:
+  # https://github.com/microsoft/edit?tab=readme-ov-file#package-naming
+  pname = "msedit";
+  version = "v1.2.0";
+
+  # Upstream recommends nightly
+  # https://github.com/microsoft/edit?tab=readme-ov-file#build-instructions
+  RUSTC_BOOTSTRAP = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "edit";
+    tag = finalAttrs.version;
+    hash = "sha256-G5U5ervW1NAQY/fnwOWv1FNuKcP+HYcAW5w87XHqgA8=";
+  };
+
+  cargoHash = "sha256-ceAaaR+N03Dq2MHYel4sHDbbYUOr/ZrtwqJwhaUbC2o=";
+
+  # Optional Dependency for find/replace support:
+  # https://github.com/microsoft/edit?tab=readme-ov-file#icu-library-name-soname
+  buildInputs = [
+    icu
+  ];
+
+  postFixup = ''
+    patchelf --add-rpath ${ icu }/lib $out/bin/*
+  '';
+
+  meta = {
+    description = "A simple editor which pays homage to the classic MS-DOS Editor";
+    homepage = "https://github.com/microsoft/edit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wrmilling ];
+    mainProgram = "edit";
+  };
+})
