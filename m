From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] examine: init at 1.0.0
Date: Fri, 23 May 2025 20:28:55 +0000
Message-ID: <410303.patch.d8b45fea9bd6@nixpkgs.nixlore.dev>
In-Reply-To: <410303@nixpkgs.nixlore.dev>
References: <410303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410303/commits/d8b45fea9bd6b2ac6645eca419d87c659b8101de
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/examine/package.nix | 68 +++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ex/examine/package.nix

diff --git a/pkgs/by-name/ex/examine/package.nix b/pkgs/by-name/ex/examine/package.nix
new file mode 100644
index 000000000000..1cc15d1a3f1c
--- /dev/null
+++ b/pkgs/by-name/ex/examine/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  just,
+  libcosmicAppHook,
+  pciutils,
+  usbutils,
+  util-linux,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "examine";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "cosmic-utils";
+    repo = "examine";
+    tag = finalAttrs.version;
+    hash = "sha256-9xYUJeAYqnDYZzjWM21HuSNDY+ZcUlTdj/g/MUH2A54=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-BcBCPkahV6+xw+K+Vk4QjwX5QI1j4hNkD9YTyL24iRA=";
+
+  nativeBuildInputs = [
+    just
+    libcosmicAppHook
+  ];
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "bin-src"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/examine"
+  ];
+
+  preFixup = ''
+    libcosmicAppWrapperArgs+=(--prefix PATH : ${
+      lib.makeBinPath [
+        pciutils
+        usbutils
+        util-linux
+      ]
+    })
+  '';
+
+  env.VERGEN_GIT_SHA = finalAttrs.version;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/cosmic-utils/examine/releases/tag/${finalAttrs.version}";
+    description = "System information viewer for the COSMIC Desktop";
+    homepage = "https://github.com/cosmic-utils/examine";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "examine";
+    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
