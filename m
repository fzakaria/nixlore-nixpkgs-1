From: "clementpoiret" <poiret.clement@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bibiman: init at 0.11.0
Date: Thu, 06 Mar 2025 09:13:10 +0000
Message-ID: <387542.patch.1e5335565da2@nixpkgs.nixlore.dev>
In-Reply-To: <387542@nixpkgs.nixlore.dev>
References: <387542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387542/commits/1e5335565da244ed13d71a6afd950a738f660ffa
X-GitHub-Login: clementpoiret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibiman/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/bi/bibiman/package.nix

diff --git a/pkgs/by-name/bi/bibiman/package.nix b/pkgs/by-name/bi/bibiman/package.nix
new file mode 100644
index 000000000000..2656334ecaba
--- /dev/null
+++ b/pkgs/by-name/bi/bibiman/package.nix
@@ -0,0 +1,39 @@
+{
+  fetchFromGitea,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bibiman";
+  version = "0.11.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "lukeflo";
+    repo = "bibiman";
+    tag = "v${version}";
+    hash = "sha256-g8C5yLtEHS/4Q312Rdse9FFymDXacIHqwg/ySpSt+NE=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-RWLKiYyUQUgAPPWTugp1G05X3B9SbknmpVLc7eSdn8U=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI for fast and simple interacting with your BibLaTeX database";
+    homepage = "https://codeberg.org/lukeflo/bibiman";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ clementpoiret ];
+    mainProgram = "bibiman";
+    platforms = lib.platforms.linux;
+  };
+}
