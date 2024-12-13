From: "confusedalex" <alex@confusedalex.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ask-mai: init at 0.20.0
Date: Fri, 13 Dec 2024 21:24:51 +0000
Message-ID: <365024.patch.3c31af96034c@nixpkgs.nixlore.dev>
In-Reply-To: <365024@nixpkgs.nixlore.dev>
References: <365024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365024/commits/3c31af96034c1d1805e87d178edc02d2f936eff0
X-GitHub-Login: confusedalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ask-mai/package.nix | 111 ++++++++++++++++++++++++++++
 1 file changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/as/ask-mai/package.nix

diff --git a/pkgs/by-name/as/ask-mai/package.nix b/pkgs/by-name/as/ask-mai/package.nix
new file mode 100644
index 000000000000..bd14cc49b463
--- /dev/null
+++ b/pkgs/by-name/as/ask-mai/package.nix
@@ -0,0 +1,111 @@
+{
+  autoPatchelfHook,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  lib,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  stdenv,
+  wails,
+  webkitgtk_4_0,
+  wrapGAppsHook3,
+  electron,
+}:
+let
+  pname = "ask-mai";
+  version = "0.20.0";
+  src = fetchFromGitHub {
+    owner = "rainu";
+    repo = "ask-mai";
+    tag = "v${version}";
+    hash = "sha256-T1COWFAPSnpmJ1GXoHHdoUxEsRtakdTX14Db5g8hQq8=";
+  };
+  frontend = stdenv.mkDerivation (finalAttrs: {
+    inherit pname version src;
+
+    nativeBuildInputs = [
+      nodejs
+      npmHooks.npmConfigHook
+      electron
+    ];
+
+    npmDeps = fetchNpmDeps {
+      inherit (finalAttrs) pname version src;
+      sourceRoot = "${finalAttrs.src.name}/frontend";
+      hash = "sha256-abTTyvTFgPTMA3U0XgCi7irchZK3s9aHSr0hGFKf0QM=";
+    };
+
+    sourceRoot = "${finalAttrs.src.name}/frontend";
+    npmPackFlags = [ "--ignore-scripts" ];
+    dontNpmInstall = true;
+
+    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+
+    buildPhase = ''
+      runHook preBuild
+
+      npm run build
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      npm install --verbose
+
+      mkdir $out/
+      cp -r ./dist/* $out/
+
+      runHook postInstall
+    '';
+  });
+in
+buildGoModule {
+  inherit pname version src;
+
+  vendorHash = "sha256-iVXanxnpSpIGC30NkPZgurb7+Kf0tf2h/DciH0eMIbA=";
+
+  nativeBuildInputs = [
+    wails
+    pkg-config
+    wrapGAppsHook3
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    webkitgtk_4_0
+  ];
+
+  postUnpack = ''
+    cp -r ${frontend} $sourceRoot/frontend/dist
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    wails build -m -s -trimpath -skipbindings -devtools -tags webkit2_40 -o ask-mai
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r ./build/bin $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A little UI-Application for asking Gen-AI";
+    homepage = "https://github.com/rainu/ask-mai";
+    mainProgram = "ask-mai";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ confusedalex ];
+    platforms = lib.platforms.linux;
+  };
+}
