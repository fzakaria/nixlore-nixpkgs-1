From: "Lucas Portela" <contato.koish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] suncord: init at 0-unstable-2024-07-23
Date: Thu, 25 Jul 2024 04:46:03 +0000
Message-ID: <329818.patch.c016b29b99f6@nixpkgs.nixlore.dev>
In-Reply-To: <329818@nixpkgs.nixlore.dev>
References: <329818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329818/commits/c016b29b99f678c257418d1c443586c041aade19
X-GitHub-Login: nicekoishi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/suncord/package.nix | 70 +++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/su/suncord/package.nix

diff --git a/pkgs/by-name/su/suncord/package.nix b/pkgs/by-name/su/suncord/package.nix
new file mode 100644
index 000000000000..33060d82f994
--- /dev/null
+++ b/pkgs/by-name/su/suncord/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  pnpm_9,
+  nodejs,
+  buildWebExtension ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "suncord";
+  version = "0-unstable-2024-07-23";
+
+  src = fetchFromGitHub {
+    owner = "verticalsync";
+    repo = "Suncord";
+    rev = "f445680d06928538542d116fc98ce8244b3b79b4";
+    hash = "sha256-SE0VTjRrDxJgjhURyYyB5uF4PzZwwNoj2LrgRHRAgNs=";
+  };
+
+  strictDeps = true;
+  dontStrip = true;
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-QkXxQtCa8HX9G6M+Hgu6EEY1ZCyShiUWS0s8zKbMq98=";
+  };
+
+  SUNCORD_HASH = finalAttrs.src.rev;
+  SUNCORD_REMOTE = "${finalAttrs.src.owner}/${finalAttrs.src.repo}";
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_9.configHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm ${if buildWebExtension then "buildWeb" else "build"} \
+    --standalone \
+    --disable-updater \
+    --legacy-peer-deps
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+
+    runHook preInstall
+    ${
+      if buildWebExtension then
+        ''
+          cp -r dist/chromium-unpacked $out
+        ''
+      else
+        ''
+          cp -r dist/ $out
+        ''
+    }
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A fork of Vencord";
+    homepage = "https://github.com/verticalsync/Suncord";
+    license = lib.licenses.gpl3Only;
+    platforms = nodejs.meta.platforms;
+    maintainers = with lib.maintainers; [ nicekoishi ];
+  };
+})
