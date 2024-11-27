From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minio-warp: init at 1.0.6
Date: Wed, 27 Nov 2024 16:05:54 +0000
Message-ID: <359607.patch.8cf70f5ff0ab@nixpkgs.nixlore.dev>
In-Reply-To: <359607@nixpkgs.nixlore.dev>
References: <359607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359607/commits/8cf70f5ff0ab5c1e8c2134f996d1b2e8a67857d4
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/mi/minio-warp/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/mi/minio-warp/package.nix

diff --git a/pkgs/by-name/mi/minio-warp/package.nix b/pkgs/by-name/mi/minio-warp/package.nix
new file mode 100644
index 000000000000..67a77b6e00b3
--- /dev/null
+++ b/pkgs/by-name/mi/minio-warp/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "minio-warp";
+  version = "1.0.6";
+
+  src = fetchFromGitHub {
+    owner = "minio";
+    repo = "warp";
+    rev = "v${version}";
+    hash = "sha256-Zfjj/cYxucjuJRzER6MczQFqu8kdfUUXqC0mcQFbk0Q=";
+  };
+
+  vendorHash = "sha256-GD9Om5jymrRbeCVGNXtaam5Dmfg99CtEeiAFENhwyyY=";
+
+  # See .goreleaser.yml
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/minio/warp/pkg.ReleaseTag=v${version}"
+    "-X github.com/minio/warp/pkg.CommitID=${src.rev}"
+    "-X github.com/minio/warp/pkg.Version=${version}"
+    "-X github.com/minio/warp/pkg.ShortCommitID=${src.rev}"
+    "-X github.com/minio/warp/pkg.ReleaseTime=1970-01-01T00:00:00Z"
+  ];
+
+  postInstall = ''
+    mv $out/bin/warp $out/bin/minio-warp
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
+    description = "S3 benchmarking tool";
+    homepage = "https://github.com/minio/warp";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ christoph-heiss ];
+    mainProgram = "minio-warp";
+  };
+}
