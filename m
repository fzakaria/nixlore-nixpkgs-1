From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] suwayomi-webui: init at 20260929.01
Date: Sun, 06 Sep 2026 02:46:04 +0000
Message-ID: <560397.patch.861b2d9d6824@nixpkgs.nixlore.dev>
In-Reply-To: <560397@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397/commits/861b2d9d6824370993ae24bbae0efbb56f73a309
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/suwayomi-webui/package.nix | 79 ++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/su/suwayomi-webui/package.nix

diff --git a/pkgs/by-name/su/suwayomi-webui/package.nix b/pkgs/by-name/su/suwayomi-webui/package.nix
new file mode 100644
index 000000000000..1dd9b83d3228
--- /dev/null
+++ b/pkgs/by-name/su/suwayomi-webui/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  pnpm,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "suwayomi-webui";
+  version = "20260929.01";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Suwayomi";
+    repo = "Suwayomi-WebUI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qw6PU9tuzWvxuHS6JiBouHnmbMZvFcjV1mLvjUsmnug=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm
+    pnpmConfigHook
+  ];
+
+  buildInputs = [
+    nodejs
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-AN4ZDHweXsLeyIAtuIpHOvpX2kxUDp0TDad4dxNQpIg=";
+  };
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail "project" "suwayomi-webui"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./node_modules/.bin/vite build
+    touch build/revision
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -a build $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "The default client for Suwayomi-Server";
+    homepage = "https://github.com/Suwayomi/Suwayomi-WebUI";
+    downloadPage = "https://github.com/Suwayomi/Suwayomi-WebUI/releases/";
+    changelog = "https://github.com/Suwayomi/Suwayomi-WebUI/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mpl20;
+    inherit (nodejs.meta) platforms;
+    maintainers = with lib.maintainers; [
+      nanoyaki
+      ratcornu
+    ];
+  };
+})
