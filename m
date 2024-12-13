From: "thinnerthinker" <thinnrthinkr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] repomix: init at 0.2.6
Date: Fri, 13 Dec 2024 19:58:35 +0000
Message-ID: <365006.patch.ffde3ffade3d@nixpkgs.nixlore.dev>
In-Reply-To: <365006@nixpkgs.nixlore.dev>
References: <365006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365006/commits/ffde3ffade3d99fe6cb3192da1b82af93ecc32f9
X-GitHub-Login: boralg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repomix/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/re/repomix/package.nix

diff --git a/pkgs/by-name/re/repomix/package.nix b/pkgs/by-name/re/repomix/package.nix
new file mode 100644
index 000000000000..d5c5e01cab0c
--- /dev/null
+++ b/pkgs/by-name/re/repomix/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildNpmPackage rec {
+  pname = "repomix";
+  version = "0.2.6";
+
+  src = fetchFromGitHub {
+    owner = "yamadashy";
+    repo = "repomix";
+    tag = "v${version}";
+    hash = "sha256-ZYU85782Z6O69KkKu4h3OqJqAgaxktEgHkcfs2ms9xg=";
+  };
+
+  npmDepsHash = "sha256-r+RIa7ACXJv4/CutnN/3S36US6r7w0EkM9dA4ShWPdU=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    npx vitest run
+    runHook postCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to pack repository contents to single file for AI consumption";
+    homepage = "https://github.com/yamadashy/repomix";
+    changelog = "https://github.com/yamadashy/repomix/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ thinnerthinker ];
+    mainProgram = "repomix";
+  };
+}
