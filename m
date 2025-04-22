From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrkflw: init at v0.3.0
Date: Tue, 22 Apr 2025 20:20:08 +0000
Message-ID: <400922.patch.fa1f1fec9955@nixpkgs.nixlore.dev>
In-Reply-To: <400922@nixpkgs.nixlore.dev>
References: <400922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400922/commits/fa1f1fec995560c99c1bfe61005a34ed5810dc95
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrkflw/package.nix | 50 ++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/wr/wrkflw/package.nix

diff --git a/pkgs/by-name/wr/wrkflw/package.nix b/pkgs/by-name/wr/wrkflw/package.nix
new file mode 100644
index 000000000000..0ef09c7f92ff
--- /dev/null
+++ b/pkgs/by-name/wr/wrkflw/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  docker,
+  openssl,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "wrkflw";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "bahdotsh";
+    repo = "wrkflw";
+    tag = "v${version}";
+    hash = "sha256-ErzlAVRyDyRo/AAbTjuBhuQtveRttB0ArUugIGuYMiY=";
+  };
+
+  cargoHash = "sha256-SbX0jWaihabl90L7KfRfFakvTDIpJcDjsfOr36T8+Xg=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    docker
+    openssl
+  ];
+
+  # Tests require docker daemon running
+  doCheck = false;
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GitHub Actions workflow validator and executor";
+    homepage = "https://github.com/bahdotsh/wrkflw";
+    license = lib.licenses.mit;
+    mainProgram = "wrkflw";
+    maintainers = with lib.maintainers; [ FKouhai ];
+    platforms = lib.platforms.linux;
+  };
+}
