From: "Tygo van den Hurk" <91738110+Tygo-van-den-Hurk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ergogen: init at 4.1.0
Date: Thu, 27 Mar 2025 13:33:12 +0000
Message-ID: <393730.patch.f782e1b6a0eb@nixpkgs.nixlore.dev>
In-Reply-To: <393730@nixpkgs.nixlore.dev>
References: <393730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393730/commits/f782e1b6a0ebf864e35733a32eebe9aa3f3884da
X-GitHub-Login: Tygo-van-den-Hurk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added the nodePackages entry.

ergogen: init at 4.1.0
---
 pkgs/by-name/er/ergogen/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/er/ergogen/package.nix

diff --git a/pkgs/by-name/er/ergogen/package.nix b/pkgs/by-name/er/ergogen/package.nix
new file mode 100644
index 000000000000..aa1477b2e02b
--- /dev/null
+++ b/pkgs/by-name/er/ergogen/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "ergogen";
+  version = "4.1.0";
+
+  forceGitDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ergogen";
+    repo = "ergogen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y4Ri5nLxbQ78LvyGARPxsvoZ9gSMxY14QuxZJg6Cu3Y=";
+  };
+
+  npmDepsHash = "sha256-BQbf/2lWLYnrSjwWjDo6QceFyR+J/vhDcVgCaytGfl0=";
+  makeCacheWritable = true;
+  dontNpmBuild = true;
+  npmPackFlags = [ "--ignore-scripts" ];
+  NODE_OPTIONS = "--openssl-legacy-provider";
+  doInstallCheck = true;
+  nativeInstallCheck = [ versionCheckHook ];
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Ergonomic keyboard layout generator.";
+    homepage = "https://ergogen.xyz";
+    mainProgram = "ergogen";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Tygo-van-den-Hurk ];
+  };
+})
