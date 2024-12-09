From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinty: init at 0.23.0
Date: Mon, 09 Dec 2024 13:13:28 +0000
Message-ID: <363568.patch.eda7f33ae6f3@nixpkgs.nixlore.dev>
In-Reply-To: <363568@nixpkgs.nixlore.dev>
References: <363568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363568/commits/eda7f33ae6f309b1672a4f7d50546ba7ec8205b2
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinty/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ti/tinty/package.nix

diff --git a/pkgs/by-name/ti/tinty/package.nix b/pkgs/by-name/ti/tinty/package.nix
new file mode 100644
index 000000000000..549bab43f688
--- /dev/null
+++ b/pkgs/by-name/ti/tinty/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+let
+  version = "0.23.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "tinty";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "tinted-theming";
+    repo = "tinty";
+    tag = "v${version}";
+    hash = "sha256-5KrXvE+RLkypqKg01Os09XGxrqv0fCMkeSD//E5WrZc=";
+  };
+
+  cargoHash = "sha256-qTHlSP9WN39KgU7Q/4/iS1H2XOikXiCAiZ/NSAFS9mM=";
+
+  # Pretty much all tests require internet access
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Base16 and base24 color scheme manager";
+    homepage = "https://github.com/tinted-theming/tinty";
+    changelog = "https://github.com/tinted-theming/tinty/blob/refs/tags/v${version}/CHANGELOG.md";
+    license = with lib.licenses; [ mit ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "tinty";
+  };
+}
