From: "Giannin" <contact@giannin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flex-launcher: init at 2.2
Date: Sun, 05 Jan 2025 18:26:02 +0000
Message-ID: <371212.patch.5ecf371f8dad@nixpkgs.nixlore.dev>
In-Reply-To: <371212@nixpkgs.nixlore.dev>
References: <371212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371212/commits/5ecf371f8dad1c87397a20fd89d51af29177dab1
X-GitHub-Login: MasterEvarior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flex-launcher/package.nix | 48 +++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/fl/flex-launcher/package.nix

diff --git a/pkgs/by-name/fl/flex-launcher/package.nix b/pkgs/by-name/fl/flex-launcher/package.nix
new file mode 100644
index 000000000000..de73d4b4480e
--- /dev/null
+++ b/pkgs/by-name/fl/flex-launcher/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  SDL2,
+  SDL2_ttf,
+  SDL2_image,
+  cmake,
+  validatePkgConfig,
+  inih,
+  lib,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flex-launcher";
+  version = "2.2";
+
+  src = fetchFromGitHub {
+    owner = "complexlogic";
+    repo = "flex-launcher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-touQMOKvp+D1vIYvyz/nU7aU9g6VXpDN3BPgoK/iYfw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    validatePkgConfig
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_ttf
+    SDL2_image
+    inih
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Customizable HTPC application launcher";
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ MasterEvarior ];
+    homepage = "https://complexlogic.github.io/flex-launcher/";
+    changelog = "https://github.com/complexlogic/flex-launcher/releases/tag/v${finalAttrs.version}";
+    mainProgram = "flex-launcher";
+  };
+})
