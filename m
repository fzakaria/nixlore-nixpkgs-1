From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/74] ardupilot-parameters: init at 0-unstable-2026-10-30
Date: Fri, 30 May 2025 06:59:50 +0000
Message-ID: <412266.patch.dfbc6419ca8a@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/dfbc6419ca8a34caa3034600bfbc777cd7f8f020
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Standalone package for ArduPilot's ParameterRepository, per-version
vehicle parameter metadata (apm.pdef.json) consumed by
QGroundControl's APM firmware plugin for offline parameter editing.
Pure data, no build.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../ar/ardupilot-parameters/package.nix       | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ar/ardupilot-parameters/package.nix

diff --git a/pkgs/by-name/ar/ardupilot-parameters/package.nix b/pkgs/by-name/ar/ardupilot-parameters/package.nix
new file mode 100644
index 000000000000..4a1960e2feb1
--- /dev/null
+++ b/pkgs/by-name/ar/ardupilot-parameters/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ardupilot-parameters";
+  version = "0-unstable-2026-10-30";
+
+  src = fetchFromGitHub {
+    owner = "ArduPilot";
+    repo = "ParameterRepository";
+    rev = "124fd7ea863c34a82ac529cca6d641951097c73a";
+    hash = "sha256-PfOj0DGdKMq6X5a56AoiloBa/1ZppQJQKeiiIf7kKI0=";
+  };
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/ardupilot-parameters
+    cp -r --no-preserve=mode -t $out/share/ardupilot-parameters -- */
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Per-version ArduPilot vehicle parameter metadata (apm.pdef.json), consumed by QGroundControl's APM firmware plugin for offline parameter editing";
+    homepage = "https://github.com/ArduPilot/ParameterRepository";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    platforms = lib.platforms.all;
+  };
+})
