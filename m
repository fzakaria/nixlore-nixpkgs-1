From: "SEIAROTg" <seiarotg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goshs: init at 1.0.2
Date: Fri, 20 Dec 2024 17:14:40 +0000
Message-ID: <366872.patch.8cfac770ffd3@nixpkgs.nixlore.dev>
In-Reply-To: <366872@nixpkgs.nixlore.dev>
References: <366872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366872/commits/8cfac770ffd3d3369b8148961d659e0ec3b8d079
X-GitHub-Login: SEIAROTg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goshs/package.nix | 50 +++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/go/goshs/package.nix

diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
new file mode 100644
index 000000000000..890f9eb47106
--- /dev/null
+++ b/pkgs/by-name/go/goshs/package.nix
@@ -0,0 +1,50 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  gitUpdater,
+  stdenv,
+  versionCheckHook,
+  lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "goshs";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "patrickhener";
+    repo = "goshs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xq9BqWhUZfk4p5C6d5Eqh98bs0ZDTjpy5KnvhV/9Jew=";
+  };
+
+  vendorHash = "sha256-ECh0K3G6VAAJihqzzlWaEQclfXa0Wp/eFL16ABa7r+0=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # utils_test.go:62: route ip+net: no such network interface
+    # does not work in sandbox even with __darwinAllowLocalNetworking
+    "-skip=^TestGetIPv4Addr$"
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Simple, yet feature-rich web server written in Go";
+    homepage = "https://goshs.de";
+    changelog = "https://github.com/patrickhener/goshs/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      fab
+      matthiasbeyer
+      seiarotg
+    ];
+    mainProgram = "goshs";
+  };
+})
