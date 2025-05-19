From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newt-go: init at 1.1.3
Date: Mon, 19 May 2025 15:13:57 +0000
Message-ID: <408752.patch.3aa3566fcace@nixpkgs.nixlore.dev>
In-Reply-To: <408752@nixpkgs.nixlore.dev>
References: <408752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408752/commits/3aa3566fcace8d8fd269b98b1ee3dea0d09cc078
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tunneling client for Pangolin

https://github.com/fosrl/newt
---
 pkgs/by-name/ne/newt-go/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ne/newt-go/package.nix

diff --git a/pkgs/by-name/ne/newt-go/package.nix b/pkgs/by-name/ne/newt-go/package.nix
new file mode 100644
index 000000000000..6f86105d62f5
--- /dev/null
+++ b/pkgs/by-name/ne/newt-go/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "newt";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "fosrl";
+    repo = "newt";
+    tag = version;
+    hash = "sha256-wfm2UI4QUiYiAJIYBiSCOD/w72WRJIv2cyLIkfqGsek=";
+  };
+
+  vendorHash = "sha256-8VlT9cy2uNhQPiUpr1jJuQSgUR6TtlbQ+etran2Htxs=";
+
+  postPatch = ''
+    substituteInPlace main.go \
+      --replace-fail "replaceme" "${version}"
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "-version" ];
+
+  meta = {
+    description = "Tunneling client for Pangolin";
+    homepage = "https://github.com/fosrl/newt";
+    changelog = "https://github.com/fosrl/newt/releases/tag/${src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "newt";
+  };
+}
