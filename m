From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] satysfiPackages.test: init at 0.0.1
Date: Fri, 10 Jan 2025 04:27:34 +0000
Message-ID: <372555.patch.9ae00eba4b3c@nixpkgs.nixlore.dev>
In-Reply-To: <372555@nixpkgs.nixlore.dev>
References: <372555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372555/commits/9ae00eba4b3cd571ae77ee0cfdfddf4585a91435
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../satysfi-packages/test/default.nix         | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/development/satysfi-packages/test/default.nix

diff --git a/pkgs/development/satysfi-packages/test/default.nix b/pkgs/development/satysfi-packages/test/default.nix
new file mode 100644
index 000000000000..83754ab6db49
--- /dev/null
+++ b/pkgs/development/satysfi-packages/test/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  satyrographosInstallHook,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  name = "satysfi-test";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "zeptometer";
+    repo = "satysfi-test";
+    tag = finalAttrs.version;
+    hash = "sha256-pA2lwAnmGyfa1Q2k906S3WXMOSxMCaU1G1Bq+LMDyUg=";
+  };
+
+  dontBuild = true;
+  dontUnpack = true;
+
+  nativeBuildInputs = [ satyrographosInstallHook ];
+
+  meta = {
+    description = "Write tests for SATySFi code";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+})
