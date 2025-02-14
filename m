From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usacloud: init at 1.14.1
Date: Fri, 14 Feb 2025 13:49:17 +0000
Message-ID: <382054.patch.7ef96705d3a6@nixpkgs.nixlore.dev>
In-Reply-To: <382054@nixpkgs.nixlore.dev>
References: <382054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382054/commits/7ef96705d3a6135f60581bc9d8fd55bbc5446c92
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usacloud/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/us/usacloud/package.nix

diff --git a/pkgs/by-name/us/usacloud/package.nix b/pkgs/by-name/us/usacloud/package.nix
new file mode 100644
index 000000000000..670c3f1e8b66
--- /dev/null
+++ b/pkgs/by-name/us/usacloud/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "usacloud";
+  version = "1.14.1";
+
+  src = fetchFromGitHub {
+    owner = "sacloud";
+    repo = "usacloud";
+    tag = "v${version}";
+    hash = "sha256-bIVC0pa+54a/OpGKOM3LH7IMZnuYDvfGOMxcIwhHI7U=";
+  };
+
+  vendorHash = "sha256-m89iw5nk34KkCh8vlnKcwoPQXprUKzETYQNzi2CtX4c=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/sacloud/usacloud/pkg/version.Revision=${src.rev}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI client for the Sakura Cloud";
+    homepage = "https://github.com/sacloud/usacloud";
+    changelog = "https://github.com/sacloud/usacloud/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ natsukium ];
+    mainProgram = "usacloud";
+  };
+}
