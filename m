From: "eriedaberrie" <eriedaberrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] syncyomi: init at 1.1.1
Date: Tue, 16 Apr 2024 07:16:25 +0000
Message-ID: <304470.patch.94e7afa70acd@nixpkgs.nixlore.dev>
In-Reply-To: <304470@nixpkgs.nixlore.dev>
References: <304470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304470/commits/94e7afa70acd17b173c4b71c6294399278b8ad36
X-GitHub-Login: eriedaberrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncyomi/package.nix | 86 ++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/sy/syncyomi/package.nix

diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
new file mode 100644
index 000000000000..ee2e6af318fc
--- /dev/null
+++ b/pkgs/by-name/sy/syncyomi/package.nix
@@ -0,0 +1,86 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, buildGoModule
+, nodejs
+, pnpm_9
+, esbuild
+}:
+
+buildGoModule rec {
+  pname = "syncyomi";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "SyncYomi";
+    repo = "SyncYomi";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-90MA62Zm9ouaf+CnYsbOm/njrUui21vW/VrwKYfsCZs=";
+  };
+
+  vendorHash = "sha256-/rpT6SatIZ+GVzmVg6b8Zy32pGybprObotyvEgvdL2w=";
+
+  web = stdenvNoCC.mkDerivation (finalAttrs: {
+    pname = "${pname}-web";
+    inherit src version;
+    sourceRoot = "${finalAttrs.src.name}/web";
+
+    pnpmDeps = pnpm_9.fetchDeps {
+      inherit (finalAttrs) pname version src sourceRoot;
+      hash = "sha256-25Bg8sTeH/w25KdfwgZNoqBXz2d5c1QD5vGb33xpTCA=";
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      pnpm_9.configHook
+    ];
+
+    env.ESBUILD_BINARY_PATH = lib.getExe (esbuild.override {
+      buildGoModule = args: buildGoModule (args // rec {
+        version = "0.17.19";
+        src = fetchFromGitHub {
+          owner = "evanw";
+          repo = "esbuild";
+          rev = "v${version}";
+          hash = "sha256-PLC7OJLSOiDq4OjvrdfCawZPfbfuZix4Waopzrj8qsU=";
+        };
+        vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+      });
+    });
+
+    buildPhase = ''
+      runHook preBuild
+      pnpm build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -r dist $out
+      runHook postInstall
+    '';
+  });
+
+  preConfigure = ''
+    cp -r $web/* web/dist
+  '';
+
+  ldflags = [
+    "-s" "-w"
+    "-X main.version=v${version}"
+  ];
+
+  postInstall = lib.optionalString (!stdenvNoCC.isDarwin) ''
+    mv $out/bin/SyncYomi $out/bin/syncyomi
+  '';
+
+  meta = {
+    description = "Open-source project to synchronize Tachiyomi manga reading progress and library across multiple devices";
+    homepage = "https://github.com/SyncYomi/SyncYomi";
+    changelog = "https://github.com/SyncYomi/SyncYomi/releases/tag/v${version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ eriedaberrie ];
+    mainProgram = "syncyomi";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
