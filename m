From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecspresso: init at 2.4.6
Date: Wed, 05 Mar 2025 18:23:07 +0000
Message-ID: <387350.patch.770aeb38c873@nixpkgs.nixlore.dev>
In-Reply-To: <387350@nixpkgs.nixlore.dev>
References: <387350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387350/commits/770aeb38c873bee43070ca2805abd735570212fe
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecspresso/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ec/ecspresso/package.nix

diff --git a/pkgs/by-name/ec/ecspresso/package.nix b/pkgs/by-name/ec/ecspresso/package.nix
new file mode 100644
index 000000000000..ef5db5c4455e
--- /dev/null
+++ b/pkgs/by-name/ec/ecspresso/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "ecspresso";
+  version = "2.4.6";
+
+  src = fetchFromGitHub {
+    owner = "kayac";
+    repo = "ecspresso";
+    tag = "v${version}";
+    hash = "sha256-tpTtGU0tqBuRu61jtEdK+/JbJsWdVEks1iKCsne9sQQ=";
+  };
+
+  subPackages = [
+    "cmd/ecspresso"
+  ];
+
+  vendorHash = "sha256-P5qx6rNFzyKA4L/bAIsdzL1McGkeRF/5ah0gRx1lBZk=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.buildDate=none"
+    "-X main.Version=${version}"
+  ];
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Deployment tool for ECS";
+    mainProgram = "ecspresso";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/kayac/ecspresso/";
+    maintainers = with lib.maintainers; [
+      FKouhai
+    ];
+  };
+}
