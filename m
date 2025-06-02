From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platomov-cpumicrocodes: init at 0-unstable-2025-05-12
Date: Mon, 02 Jun 2025 11:04:48 +0000
Message-ID: <413202.patch.cfc176d10d6f@nixpkgs.nixlore.dev>
In-Reply-To: <413202@nixpkgs.nixlore.dev>
References: <413202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413202/commits/cfc176d10d6f510f2c98078931dd1e60344b2cdc
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a prerequisite to having something like ucodenix in Nixpkgs

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 .../pl/platomav-cpumicrocodes/package.nix     | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pl/platomav-cpumicrocodes/package.nix

diff --git a/pkgs/by-name/pl/platomav-cpumicrocodes/package.nix b/pkgs/by-name/pl/platomav-cpumicrocodes/package.nix
new file mode 100644
index 000000000000..0d63b4cd49c0
--- /dev/null
+++ b/pkgs/by-name/pl/platomav-cpumicrocodes/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "platomav-cpumicrocodes";
+  version = "0-unstable-2025-05-12";
+
+  src = fetchFromGitHub {
+    owner = "platomav";
+    repo = "CPUMicrocodes";
+    rev = "2bcc2d8cb648c3397ea7381ca6887a9e3fdd6164";
+    hash = "sha256-nnim3432n3+iwD2alY1cigQE7GKnI8BkyZDJTzood+E=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/microcodes
+    cp -r $src/* $out/share/microcodes
+    rm $out/share/microcodes/README.md
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Intel, AMD, VIA & Freescale CPU Microcode Repositories";
+    homepage = "https://github.com/platomav/CPUMicrocodes";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ johnrtitor ];
+  };
+}
