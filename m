From: "Ilya Savitsky" <ilya.savitsky@codethink.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tact: init at 1.6.7
Date: Thu, 24 Apr 2025 11:51:26 +0000
Message-ID: <401419.patch.c98ce2985f07@nixpkgs.nixlore.dev>
In-Reply-To: <401419@nixpkgs.nixlore.dev>
References: <401419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401419/commits/c98ce2985f077ba84683fffe11e3c991e0c9b320
X-GitHub-Login: ipsavitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tact/package.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ta/tact/package.nix

diff --git a/pkgs/by-name/ta/tact/package.nix b/pkgs/by-name/ta/tact/package.nix
new file mode 100644
index 000000000000..5d57f473bad3
--- /dev/null
+++ b/pkgs/by-name/ta/tact/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  pkgs,
+  stdenv,
+  nodejs,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  yarnInstallHook,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tact";
+  version = "1.6.7";
+  src = fetchFromGitHub {
+    owner = "tact-lang";
+    repo = "tact";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U1ZRob6lE/kAEVZ5XnXgeimrXPvdccUhxdCNIzP6Rj0=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-7uQOXoFHAnZe+8KUgoHPMDkiOKUzQsj8ppHX3CR7RLI=";
+  };
+
+  yarnBuildScript = "build:fast";
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    nodejs
+  ];
+
+  meta = {
+    description = "Tact compiler for TON blockchain";
+    changelog = "https://github.com/tact-lang/tact/releases/tag/v${finalAttrs.version}";
+    homepage = "https://tact-lang.org/";
+    maintainers = with lib.maintainers; [ ipsavitsky ];
+    mainProgram = "tact"; # but also contains tact-fmt and unboc
+    license = lib.licenses.mit;
+  };
+})
