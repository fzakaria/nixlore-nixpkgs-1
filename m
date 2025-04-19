From: "Stephen D" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tile-downloader: init at 0.1.0
Date: Sat, 19 Apr 2025 15:17:37 +0000
Message-ID: <400095.patch.418d384d9482@nixpkgs.nixlore.dev>
In-Reply-To: <400095@nixpkgs.nixlore.dev>
References: <400095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400095/commits/418d384d94821cb8423b37be409a0743f0807367
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tile-downloader/package.nix | 46 +++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ti/tile-downloader/package.nix

diff --git a/pkgs/by-name/ti/tile-downloader/package.nix b/pkgs/by-name/ti/tile-downloader/package.nix
new file mode 100644
index 000000000000..6bd03ea45222
--- /dev/null
+++ b/pkgs/by-name/ti/tile-downloader/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tile-downloader";
+  version = "0.1.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.scd31.com";
+    owner = "stephen";
+    repo = "tile-downloader";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+FnLGMUGyuaN7uPRvuounDKwF6pV9NKv3r/ajdKtdCE=";
+  };
+
+  cargoHash = "sha256-jKNp+YJKZ3qpaDzwi3DvFaZAipRhm1+sTtKBtQEj7qI=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    openssl
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Multi-threaded raster tile downloader, primarily designed for downloading OSM tiles for usage offline";
+    mainProgram = "tile-downloader";
+    homepage = "https://gitlab.scd31.com/stephen/tile-downloader";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ scd31 ];
+  };
+})
