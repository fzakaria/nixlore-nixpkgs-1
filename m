From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fusion: init at 0.8.9
Date: Mon, 04 Nov 2024 09:28:19 +0000
Message-ID: <353616.patch.655bab40f546@nixpkgs.nixlore.dev>
In-Reply-To: <353616@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616/commits/655bab40f5464f7e255166aa8c67c38c635be165
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fu/fusion/frontend-pin-version.patch      | 15 +++++
 pkgs/by-name/fu/fusion/package.nix            | 67 +++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/fu/fusion/frontend-pin-version.patch
 create mode 100644 pkgs/by-name/fu/fusion/package.nix

diff --git a/pkgs/by-name/fu/fusion/frontend-pin-version.patch b/pkgs/by-name/fu/fusion/frontend-pin-version.patch
new file mode 100644
index 000000000000..692e3996f3e0
--- /dev/null
+++ b/pkgs/by-name/fu/fusion/frontend-pin-version.patch
@@ -0,0 +1,15 @@
+diff --git a/vite.config.ts b/vite.config.ts
+index 880b306..01f7a92 100644
+--- a/vite.config.ts
++++ b/vite.config.ts
+@@ -6,9 +6,7 @@ export default defineConfig({
+ 	plugins: [sveltekit()],
+ 	define: {
+ 		'import.meta.env.FUSION': JSON.stringify({
+-			version:
+-				execSync('git describe --tags --abbrev=0').toString().trimEnd() ||
+-				execSync('git rev-parse --short HEAD').toString().trimEnd()
++			version: process.env.version
+ 		})
+ 	},
+ 	server: {
diff --git a/pkgs/by-name/fu/fusion/package.nix b/pkgs/by-name/fu/fusion/package.nix
new file mode 100644
index 000000000000..57db6b10c5d2
--- /dev/null
+++ b/pkgs/by-name/fu/fusion/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  buildGoModule,
+  mockgen,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "fusion";
+  version = "0.8.9";
+
+  src = fetchFromGitHub {
+    owner = "0x2E";
+    repo = "fusion";
+    rev = "v${version}";
+    hash = "sha256-nI587lshHlwZMnGGtzkLSaWc8OvY8QfPsdmAR2j+slI=";
+  };
+
+  frontend = buildNpmPackage {
+    pname = "fusion-frontend";
+    inherit version;
+    src = "${src}/frontend";
+
+    patches = [ ./frontend-pin-version.patch ];
+
+    npmDepsHash = "sha256-sOdviGGVB41IjO2tpw655dSxuqxufQGo2CqmsjNCDn0=";
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r build $out
+
+      runHook postInstall
+    '';
+  };
+
+  vendorHash = "sha256-isSoDDJLWIxmihu9txcPMDBJ+l323yrfXqyhqtEAoUI=";
+
+  subPackages = [ "cmd/server" ];
+
+  overrideModAttrs = prev: {
+    nativeBuildInputs = prev.nativeBuildInputs ++ [ mockgen ];
+
+    preBuild = ''
+      go generate ./...
+    '';
+  };
+
+  preBuild = ''
+    cp -r ${frontend} frontend/build
+  '';
+
+  postInstall = ''
+    mv $out/bin/server $out/bin/fusion
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight, self-hosted friendly RSS aggregator and reader";
+    homepage = "https://github.com/0x2E/fusion";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "fusion";
+  };
+}
