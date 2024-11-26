From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wikit: init at 4.4-unstable-2022-10-17
Date: Tue, 26 Nov 2024 22:27:00 +0000
Message-ID: <359439.patch.a66f6b266547@nixpkgs.nixlore.dev>
In-Reply-To: <359439@nixpkgs.nixlore.dev>
References: <359439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359439/commits/a66f6b266547d6bbfcc23cf4187619ac0d81ee6a
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wikit/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/wi/wikit/package.nix

diff --git a/pkgs/by-name/wi/wikit/package.nix b/pkgs/by-name/wi/wikit/package.nix
new file mode 100644
index 000000000000..692f646598a7
--- /dev/null
+++ b/pkgs/by-name/wi/wikit/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnInstallHook,
+  nodejs,
+  installShellFiles,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wikit";
+  version = "4.4-unstable-2022-10-17";
+
+  src = fetchFromGitHub {
+    owner = "KorySchneider";
+    repo = "wikit";
+    rev = "6432c6020606868cc5f240d0317040e38b992292";
+    hash = "sha256-WCKLqxNtO+iECfBzQwMn31Pcz/cGWMihTvoHPaQAmak=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-UAqMpb7zM/oVxE6gNkjk6IUoufATc0q2TM10P/A1Rqs=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnInstallHook
+    nodejs
+    installShellFiles
+  ];
+
+  postInstall = ''
+    installManPage ${finalAttrs.src}/data/wikit.1
+  '';
+
+  meta = {
+    description = "Command line program for getting Wikipedia summaries";
+    homepage = "https://github.com/KorySchneider/wikit";
+    changelog = "https://github.com/KorySchneider/wikit/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ theobori ];
+    mainProgram = "wikit";
+  };
+})
