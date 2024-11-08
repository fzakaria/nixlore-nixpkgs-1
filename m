From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencommit: init at 3.2.1
Date: Fri, 08 Nov 2024 09:06:58 +0000
Message-ID: <354432.patch.b3090b4d68bc@nixpkgs.nixlore.dev>
In-Reply-To: <354432@nixpkgs.nixlore.dev>
References: <354432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354432/commits/b3090b4d68bcd493ac5a0231f0fcfba865f1803c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c4cfa34cd6ef34c0c0cd104f65c3be72cae50f56)
---
 pkgs/by-name/op/opencommit/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/op/opencommit/package.nix

diff --git a/pkgs/by-name/op/opencommit/package.nix b/pkgs/by-name/op/opencommit/package.nix
new file mode 100644
index 000000000000..ae89601f8ce3
--- /dev/null
+++ b/pkgs/by-name/op/opencommit/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage rec {
+  pname = "opencommit";
+  version = "3.2.1";
+
+  src = fetchFromGitHub {
+    owner = "di-sukharev";
+    repo = "opencommit";
+    rev = "v${version}";
+    hash = "sha256-+uKb7qhQJEbuatPsewSGgVd5J6WtsrNO+hE59/KZIJI=";
+  };
+
+  npmDepsHash = "sha256-6tzV4iP7YzlbqOTgYf9XoTmIFPSBug0wYDelc6wcbCA=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "AI-powered commit message generator";
+    homepage = "https://www.npmjs.com/package/opencommit";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.matteopacini ];
+    mainProgram = "oco";
+  };
+
+}
