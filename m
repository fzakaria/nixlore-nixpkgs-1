From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argo-expr: init at 1.1.3
Date: Mon, 04 Nov 2024 01:07:21 +0000
Message-ID: <353548.patch.3047da7e8640@nixpkgs.nixlore.dev>
In-Reply-To: <353548@nixpkgs.nixlore.dev>
References: <353548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353548/commits/3047da7e864064458313de25cce5dc95321081dc
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/ar/argo-expr/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ar/argo-expr/package.nix

diff --git a/pkgs/by-name/ar/argo-expr/package.nix b/pkgs/by-name/ar/argo-expr/package.nix
new file mode 100644
index 000000000000..9048d604a6b2
--- /dev/null
+++ b/pkgs/by-name/ar/argo-expr/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "argo-expr";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "blacha";
+    repo = "argo-expr";
+    rev = "v${version}";
+    hash = "sha256-XQnPFzT3PRmKeAQXLzBE5R2VvXotzxmsq+u9u5iE1QA=";
+  };
+
+  vendorHash = "sha256-HGmJVxmAj9ijsWX+qJ7J9l3uO7WvXtRU2gvx2G7N7/M=";
+
+  ldflags = [ "-X main.Version=v${version}" ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Argo expression tester";
+    homepage = "https://github.com/blacha/argo-expr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ l0b0 ];
+    mainProgram = "argo-expr";
+  };
+}
