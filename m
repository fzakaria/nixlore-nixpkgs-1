From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bower2nix: init at 3.2.0-unstable-2024-06-25
Date: Sat, 24 Aug 2024 03:42:25 +0000
Message-ID: <336932.patch.3948928d1c57@nixpkgs.nixlore.dev>
In-Reply-To: <336932@nixpkgs.nixlore.dev>
References: <336932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336932/commits/3948928d1c57c3a6272f340c6d94572971b77f32
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bower2nix/package.nix | 44 +++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/bo/bower2nix/package.nix

diff --git a/pkgs/by-name/bo/bower2nix/package.nix b/pkgs/by-name/bo/bower2nix/package.nix
new file mode 100644
index 000000000000..c0db35461b57
--- /dev/null
+++ b/pkgs/by-name/bo/bower2nix/package.nix
@@ -0,0 +1,44 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  git,
+  lib,
+  nix,
+  unstableGitUpdater,
+}:
+
+buildNpmPackage rec {
+  pname = "bower2nix";
+  version = "3.2.0-unstable-2024-06-25";
+
+  src = fetchFromGitHub {
+    owner = "rvl";
+    repo = "bower2nix";
+    rev = "b5da44f055c7561ed7a46226b3be0070e07d80e6";
+    hash = "sha256-da+m2UWQ83tW1o0P1qvw35KpsXL/BDTeShg4KxL+7Ck=";
+  };
+
+  npmDepsHash = "sha256-TK1sqF2J/hQuP3bgGA4MolLA7LWWuYNnqf4gDyU154k=";
+
+  npmBuildScript = "prepare";
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        git
+        nix
+      ]
+    }"
+  ];
+
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+
+  meta = {
+    changelog = "https://github.com/rvl/bower2nix/releases/tag/v${version}";
+    description = "Generate nix expressions to fetch bower dependencies";
+    homepage = "https://github.com/rvl/bower2nix";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "bower2nix";
+    maintainers = [ ];
+  };
+}
