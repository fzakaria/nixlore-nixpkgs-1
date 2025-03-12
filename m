From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dircolors-solarized: init module
Date: Wed, 12 Mar 2025 19:01:52 +0000
Message-ID: <389316.patch.da526877b6fd@nixpkgs.nixlore.dev>
In-Reply-To: <389316@nixpkgs.nixlore.dev>
References: <389316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389316/commits/da526877b6fdf705d214d2f4874a8e33a7f834fd
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../di/dircolors-solarized/package.nix        | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/di/dircolors-solarized/package.nix

diff --git a/pkgs/by-name/di/dircolors-solarized/package.nix b/pkgs/by-name/di/dircolors-solarized/package.nix
new file mode 100644
index 000000000000..3b02cd7adbcd
--- /dev/null
+++ b/pkgs/by-name/di/dircolors-solarized/package.nix
@@ -0,0 +1,39 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "dircolors-solarized";
+  version = "0-unstable-2025-02-03";
+
+  src = fetchFromGitHub {
+    owner = "seebi";
+    repo = "dircolors-solarized";
+    rev = "52bfa164e4388ee232f6a9235f62e8482e1f1767";
+    hash = "sha256-+2t9OsyD9QkamsFbgmgehBrfszBQmv1Y0C94T4g16GI=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    for f in dircolors.*; do
+      install -Dm644 $f $out/''${f#dircolors.}
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Repository of themes for GNU, supporting Solarized color scheme";
+    homepage = "https://github.com/seebi/dircolors-solarized";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ polyfloyd ];
+  };
+}
