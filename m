From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lipo-go: init at 0.9.3
Date: Thu, 26 Dec 2024 15:55:50 +0000
Message-ID: <368367.patch.b0e9942d0947@nixpkgs.nixlore.dev>
In-Reply-To: <368367@nixpkgs.nixlore.dev>
References: <368367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368367/commits/b0e9942d094717421ae006e99f6c0a5a55bb137a
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lipo-go/package.nix | 59 +++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/li/lipo-go/package.nix

diff --git a/pkgs/by-name/li/lipo-go/package.nix b/pkgs/by-name/li/lipo-go/package.nix
new file mode 100644
index 000000000000..b2cdfef1aadf
--- /dev/null
+++ b/pkgs/by-name/li/lipo-go/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  ast-grep,
+  versionCheckHook,
+  nix-update-script,
+  lipo-go,
+}:
+buildGoModule rec {
+  pname = "lipo-go";
+  version = "0.9.3";
+
+  src = fetchFromGitHub {
+    owner = "konoui";
+    repo = "lipo";
+    tag = "v${version}";
+    hash = "sha256-FW2mOsshpXCTTjijo0RFdsYX883P2cudyclRtvkCxa0=";
+  };
+  vendorHash = "sha256-7M6CRxJd4fgYQLJDkNa3ds3f7jOp3dyloOZtwMtCBQk=";
+
+  nativeBuildInputs = [ ast-grep ];
+
+  postPatch =
+    # Remove the test case that is not compatible with nix-build
+    ''
+      ast-grep run \
+        --pattern 'func TestLipo_ArchsToLocalFiles($$$) { $$$ }' \
+        --rewrite "" \
+        pkg/lipo/archs_test.go
+    '';
+  buildPhase = ''
+    runHook preBuild
+
+    make build VERSION=${version} REVISION="" BINARY=$out/bin/lipo
+
+    runHook postBuild
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/lipo";
+  versionCheckProgramArg = [ "-version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Designed to be compatible with macOS lipo, written in golang";
+    homepage = "https://github.com/konoui/lipo";
+    changelog = "https://github.com/konoui/lipo/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "lipo";
+  };
+}
