From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shortscan: init at 0.9.2
Date: Sat, 05 Jul 2025 12:35:17 +0000
Message-ID: <422699.patch.4ca6869c8cfd@nixpkgs.nixlore.dev>
In-Reply-To: <422699@nixpkgs.nixlore.dev>
References: <422699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422699/commits/4ca6869c8cfdc570d6b5970f15cfaf626ead6877
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIS short filename enumeration tool

https://github.com/bitquark/shortscan
---
 pkgs/by-name/sh/shortscan/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/sh/shortscan/package.nix

diff --git a/pkgs/by-name/sh/shortscan/package.nix b/pkgs/by-name/sh/shortscan/package.nix
new file mode 100644
index 000000000000..ef6c12624cc2
--- /dev/null
+++ b/pkgs/by-name/sh/shortscan/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "shortscan";
+  version = "0.9.2";
+
+  src = fetchFromGitHub {
+    owner = "bitquark";
+    repo = "shortscan";
+    tag = "v${version}";
+    hash = "sha256-pJKhaeax1aHSR8OT6jp/Pe5bMBA7ASLF1MMlzd4Ppag=";
+  };
+
+  vendorHash = "sha256-KBQP4fFs6P6I+ch1n4Raeu1or2wWhFeTv1b3DpIWAP8=";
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
+  meta = {
+    description = "IIS short filename enumeration tool";
+    homepage = "https://github.com/bitquark/shortscan";
+    changelog = "https://github.com/bitquark/shortscan/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "shortscan";
+  };
+}
