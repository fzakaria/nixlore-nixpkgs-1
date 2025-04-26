From: "Eric Roberts" <eric@ericroberts.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncc: init at 0.38.3
Date: Sat, 26 Apr 2025 18:47:13 +0000
Message-ID: <402099.patch.2f9dd99926e5@nixpkgs.nixlore.dev>
In-Reply-To: <402099@nixpkgs.nixlore.dev>
References: <402099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402099/commits/2f9dd99926e5941fcc80b5890e5cec171a945ab4
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncc/package.nix | 44 +++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/nc/ncc/package.nix

diff --git a/pkgs/by-name/nc/ncc/package.nix b/pkgs/by-name/nc/ncc/package.nix
new file mode 100644
index 000000000000..e6a55a3664e4
--- /dev/null
+++ b/pkgs/by-name/nc/ncc/package.nix
@@ -0,0 +1,44 @@
+{
+  fetchFromGitHub,
+  fetchYarnDeps,
+  lib,
+  nix-update-script,
+  nodejs,
+  stdenvNoCC,
+  yarnBuildHook,
+  yarnConfigHook,
+  yarnInstallHook,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ncc";
+  version = "0.38.3";
+
+  src = fetchFromGitHub {
+    owner = "vercel";
+    repo = "ncc";
+    rev = finalAttrs.version;
+    hash = "sha256-NW9o0I+pzA9nCXY0S13OsB33adI+D76PX/cjGZ+Ju6Q=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-ZJOcWZH2h3Io6M5tzs8CUB4T1GZ5QQhjN4RbpHkJpZ4=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    nodejs
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://www.npmjs.com/package/@vercel/ncc";
+    description = "Simple CLI for compiling a Node.js module into a single file, together with all its dependencies, gcc-style";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.three ];
+    mainProgram = "ncc";
+  };
+})
