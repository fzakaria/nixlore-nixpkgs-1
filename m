From: "Hannes" <h@nnes.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] json-sort-cli: init at 2.0.2
Date: Thu, 16 Jan 2025 03:06:53 +0000
Message-ID: <374206.patch.8db76ca7c3ea@nixpkgs.nixlore.dev>
In-Reply-To: <374206@nixpkgs.nixlore.dev>
References: <374206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374206/commits/8db76ca7c3ea63ee43d05e317935196a565ff83e
X-GitHub-Login: Hasnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-sort-cli/package.nix | 40 +++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/js/json-sort-cli/package.nix

diff --git a/pkgs/by-name/js/json-sort-cli/package.nix b/pkgs/by-name/js/json-sort-cli/package.nix
new file mode 100644
index 000000000000..16b8ce35bcb0
--- /dev/null
+++ b/pkgs/by-name/js/json-sort-cli/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs,
+  nix-update-script,
+}:
+
+buildNpmPackage rec {
+  pname = "json-sort-cli";
+  version = "2.0.2";
+
+  src = fetchFromGitHub {
+    owner = "tillig";
+    repo = "json-sort-cli";
+    rev = "v${version}";
+    hash = "sha256-h7RlAFSb2pFolkd+0M5tddPxM5RgZJtNLLAoTuYNdIQ=";
+  };
+
+  npmDepsHash = "sha256-g+6yLvEnZ2Zi7+4M+KDVSL2Qf3COWGgiBtpYrwG4HRM=";
+  dontNpmBuild = true;
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    npm run test
+    runHook postCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI interface to json-stable-stringify.";
+    homepage = "https://github.com/tillig/json-sort-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hasnep ];
+    inherit (nodejs.meta) platforms;
+    mainProgram = "json-sort";
+  };
+}
