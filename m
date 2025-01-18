From: =?utf-8?q?T=C3=A9rence_Chateign=C3=A9?= <terence.chateigne@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] har-to-k6: init at 0.14.10
Date: Sat, 18 Jan 2025 22:58:44 +0000
Message-ID: <374901.patch.fb944e3cb758@nixpkgs.nixlore.dev>
In-Reply-To: <374901@nixpkgs.nixlore.dev>
References: <374901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374901/commits/fb944e3cb758aa24ad7e3cbabeb37f1dece76057
X-GitHub-Login: cterence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/har-to-k6/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ha/har-to-k6/package.nix

diff --git a/pkgs/by-name/ha/har-to-k6/package.nix b/pkgs/by-name/ha/har-to-k6/package.nix
new file mode 100644
index 000000000000..a09cfb21d2b8
--- /dev/null
+++ b/pkgs/by-name/ha/har-to-k6/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildNpmPackage rec {
+  pname = "har-to-k6";
+  version = "0.14.10";
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = "har-to-k6";
+    tag = "v${version}";
+    hash = "sha256-eBy5rBZt9v8XFOSGQPhJWAGy2XuhyuG013A6ex2AxE4=";
+  };
+
+  dontNpmBuild = true;
+
+  npmDepsHash = "sha256-RuK3CzcMkPt5MFEZpYBDtMMShHTT/115pRk1CmRkiek=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Converts LI-HAR and HAR to K6 script";
+    homepage = "https://github.com/grafana/har-to-k6";
+    changelog = "https://github.com/grafana/har-to-k6/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cterence ];
+    mainProgram = "har-to-k6";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
