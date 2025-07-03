From: "erdnaxe" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] excalidraw-app: init at 0.18.0
Date: Thu, 03 Jul 2025 06:15:30 +0000
Message-ID: <421980.patch.cf89abfad2c3@nixpkgs.nixlore.dev>
In-Reply-To: <421980@nixpkgs.nixlore.dev>
References: <421980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421980/commits/cf89abfad2c3d709809d7bedb1e80bf65318c2bb
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/excalidraw-app/package.nix | 53 ++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ex/excalidraw-app/package.nix

diff --git a/pkgs/by-name/ex/excalidraw-app/package.nix b/pkgs/by-name/ex/excalidraw-app/package.nix
new file mode 100644
index 000000000000..281f5c599893
--- /dev/null
+++ b/pkgs/by-name/ex/excalidraw-app/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchYarnDeps,
+  fetchFromGitHub,
+  yarnConfigHook,
+  yarnBuildHook,
+  nodejs,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "excalidraw-app";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "excalidraw";
+    repo = "excalidraw";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Nfzh5rNvHP7R418PP44FXD7xNenzmzMHu7RLAdJsE/c=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-R3O/nHSp7gUC4tNAq7HoIY+k/5kgx5gew2uFOPAPWW8=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    nodejs
+  ];
+
+  yarnBuildScript = "build:app:docker";
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r excalidraw-app/build $out
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    changelog = "https://github.com/excalidraw/excalidraw/blob/${finalAttrs.src.tag}/packages/excalidraw/CHANGELOG.md";
+    description = "Virtual whiteboard for sketching hand-drawn like diagrams";
+    homepage = "https://github.com/excalidraw/excalidraw";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ erdnaxe ];
+  };
+})
