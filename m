From: "David Wronek" <david@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] samfirm-js: init at 0.3.0-unstable-2023-12-27
Date: Sat, 14 Jun 2025 16:39:47 +0000
Message-ID: <416737.patch.e1d7968b15a0@nixpkgs.nixlore.dev>
In-Reply-To: <416737@nixpkgs.nixlore.dev>
References: <416737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416737/commits/e1d7968b15a0d6f0b23fce9f2936734dcd945685
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david@mainlining.org>
---
 pkgs/by-name/sa/samfirm-js/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/sa/samfirm-js/package.nix

diff --git a/pkgs/by-name/sa/samfirm-js/package.nix b/pkgs/by-name/sa/samfirm-js/package.nix
new file mode 100644
index 000000000000..f1f460a04145
--- /dev/null
+++ b/pkgs/by-name/sa/samfirm-js/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "samfirm-js";
+  version = "0.3.0-unstable-2023-12-27";
+
+  src = fetchFromGitHub {
+    owner = "DavidArsene";
+    repo = "samfirm.js";
+    rev = "5e2537c2452c3033259a1e4399d9bb755e99f1da";
+    hash = "sha256-81nWdIXJMXy5P37K9A3hAdLrYAEtqPJy7baM1Z22tzs=";
+  };
+
+  npmDepsHash = "sha256-os75tFpyxzxGpt5Era+K+zgMJyfwD4u0AtTRLC/fPUQ=";
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 dist/index.js $out/bin/samfirm-js
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Program for downloading Samsung firmware";
+    homepage = "https://github.com/DavidArsene/samfirm.js";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "samfirm-js";
+  };
+}
