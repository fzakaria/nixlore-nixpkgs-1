From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] configarr: init at 1.13.4
Date: Sun, 27 Apr 2025 22:01:10 +0000
Message-ID: <402381.patch.e0092cfbb713@nixpkgs.nixlore.dev>
In-Reply-To: <402381@nixpkgs.nixlore.dev>
References: <402381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402381/commits/e0092cfbb71353480bd6b1c3b9f471c9f61ef3b4
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/configarr/package.nix | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/co/configarr/package.nix

diff --git a/pkgs/by-name/co/configarr/package.nix b/pkgs/by-name/co/configarr/package.nix
new file mode 100644
index 000000000000..6ba0cbbf1753
--- /dev/null
+++ b/pkgs/by-name/co/configarr/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nodejs,
+  pnpm_10,
+  makeBinaryWrapper,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "configarr";
+  version = "1.13.4";
+
+  src = fetchFromGitHub {
+    owner = "raydak-labs";
+    repo = "configarr";
+    tag = "v1.13.4";
+    hash = "sha256-hfP1hrqK/ueuY4ll1Cr4msdJO0yu/mVTVYLP+u/xB5U=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_10.configHook
+    makeBinaryWrapper
+  ];
+
+  pnpmDeps = pnpm_10.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-NYq8nLML2C1ZgxecmchyeaC3sRsUSgRjwLto84yqboI=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    pnpm test
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/share bundle.cjs
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/configarr \
+      --add-flags "$out/share/bundle.cjs"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Sync TRaSH Guides + custom configs with Sonarr/Radarr";
+    homepage = "https://github.com/raydak-labs/configarr";
+    changelog = "https://github.com/raydak-labs/configarr/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ lord-valen ];
+    mainProgram = "configarr";
+    platforms = lib.platforms.all;
+  };
+})
