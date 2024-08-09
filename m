From: "Spencer Heywood" <github@heywoodlh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] create-dmg: init at 1.2.2
Date: Fri, 09 Aug 2024 19:39:17 +0000
Message-ID: <333518.patch.0604d2329879@nixpkgs.nixlore.dev>
In-Reply-To: <333518@nixpkgs.nixlore.dev>
References: <333518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333518/commits/0604d2329879d675bfc13911911845a81d29bef5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9345170f02a7866bf3dc0a18f04772784f2a8003)
---
 pkgs/by-name/cr/create-dmg/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/cr/create-dmg/package.nix

diff --git a/pkgs/by-name/cr/create-dmg/package.nix b/pkgs/by-name/cr/create-dmg/package.nix
new file mode 100644
index 000000000000..c1a242369c70
--- /dev/null
+++ b/pkgs/by-name/cr/create-dmg/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "create-dmg";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "create-dmg";
+    repo = "create-dmg";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-oWrQT9nuFcJRwwXd5q4IqhG7M77aaazBG0+JSHAzPvw=";
+  };
+
+  dontBuild = true;
+
+  installFlags = [ "prefix=$(out)" ];
+
+  meta = {
+    description = "Shell script to build fancy DMGs";
+    homepage = "https://github.com/create-dmg/create-dmg";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ heywoodlh ];
+    changelog = "https://github.com/create-dmg/create-dmg/releases/tag/v${finalAttrs.version}";
+    mainProgram = "create-dmg";
+  };
+})
