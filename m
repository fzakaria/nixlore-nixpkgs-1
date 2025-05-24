From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svg-text-to-path: init at 2.0.4
Date: Sat, 24 May 2025 21:54:08 +0000
Message-ID: <410641.patch.0fedafa2a960@nixpkgs.nixlore.dev>
In-Reply-To: <410641@nixpkgs.nixlore.dev>
References: <410641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410641/commits/0fedafa2a960b5c296eb4bdd08cd976aaf139207
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svg-text-to-path/package.nix | 33 ++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/sv/svg-text-to-path/package.nix

diff --git a/pkgs/by-name/sv/svg-text-to-path/package.nix b/pkgs/by-name/sv/svg-text-to-path/package.nix
new file mode 100644
index 000000000000..3955b0cccdf8
--- /dev/null
+++ b/pkgs/by-name/sv/svg-text-to-path/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "svg-text-to-path";
+  version = "2.0.4";
+
+  src = fetchFromGitHub {
+    owner = "paulzi";
+    repo = "svg-text-to-path";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1LW4jYRawP+BM1UtFJiTdcWVnFsEtRdVMlpZgbpZZ8Q=";
+  };
+
+  npmDepsHash = "sha256-HBV002dwyWwb9dBBpQY4FFZ/U0lfrXNEmNz4Aa0gRKw=";
+  npmPackFlags = [ "--ignore-scripts" ];
+  dontNpmBuild = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Convert svg nodes to vector font-free elements";
+    homepage = "https://github.com/paulzi/svg-text-to-path";
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    license = lib.licenses.mit;
+    mainProgram = "svg-text-to-path";
+    platforms = lib.platforms.unix;
+  };
+})
