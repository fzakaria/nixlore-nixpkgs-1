From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meowpdf: init at 1.0.0
Date: Sun, 04 May 2025 13:14:56 +0000
Message-ID: <404117.patch.4c3ce3fc9e8c@nixpkgs.nixlore.dev>
In-Reply-To: <404117@nixpkgs.nixlore.dev>
References: <404117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404117/commits/4c3ce3fc9e8cb814cdc7d1b63601c7b591947dea
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meowpdf/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/me/meowpdf/package.nix

diff --git a/pkgs/by-name/me/meowpdf/package.nix b/pkgs/by-name/me/meowpdf/package.nix
new file mode 100644
index 000000000000..12178de39838
--- /dev/null
+++ b/pkgs/by-name/me/meowpdf/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "meowpdf";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "monoamine11231";
+    repo = "meowpdf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C5GqyZW0pDmBuaKM890hx2JZtkZqZx+x/RZFCPhpjho=";
+  };
+
+  cargoHash = "sha256-hCGMm0ORKuyyWU5D9k+nthSwmq8ALz0qASLDaMiW30U=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  meta = {
+    description = "PDF viewer for the Kitty terminal with GUI-like usage and Vim-like keybindings written in Rust";
+    homepage = "https://github.com/monoamine11231/meowpdf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arthsmn ];
+    mainProgram = "meowpdf";
+    platforms = lib.platforms.linux;
+  };
+})
