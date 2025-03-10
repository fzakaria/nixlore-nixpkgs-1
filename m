From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otf2: init at 3.0.3
Date: Mon, 10 Mar 2025 22:47:52 +0000
Message-ID: <388838.patch.49fe698936f0@nixpkgs.nixlore.dev>
In-Reply-To: <388838@nixpkgs.nixlore.dev>
References: <388838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388838/commits/49fe698936f050b48d496b34e5bd30aee9bc1568
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to bump `eztrace` to the latest version.
---
 pkgs/by-name/ot/otf2/package.nix | 35 ++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ot/otf2/package.nix

diff --git a/pkgs/by-name/ot/otf2/package.nix b/pkgs/by-name/ot/otf2/package.nix
new file mode 100644
index 000000000000..4f13a14dd229
--- /dev/null
+++ b/pkgs/by-name/ot/otf2/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "otf2";
+  version = "3.0.3";
+
+  src = fetchurl {
+    url = "http://perftools.pages.jsc.fz-juelich.de/cicd/otf2/tags/otf2-${finalAttrs.version}/otf2-${finalAttrs.version}.tar.gz";
+    hash = "sha256-GKOQX3kXNAOH4+3I5XZvMasa9B9OzFZl2mx2nKIcTug=";
+  };
+
+  configureFlags = [
+    "--enable-backend-test-runs"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doCheck = true;
+  doInstallCheck = true;
+
+  versionCheckProgram = [ "${placeholder "out"}/bin/otf2-config" ];
+
+  meta = {
+    homepage = "https://www.vi-hps.org/projects/score-p";
+    changelog = "https://perftools.pages.jsc.fz-juelich.de/cicd/otf2/tags/otf2-${finalAttrs.version}/ChangeLog.txt";
+    description = "Open Trace Format 2 library";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ lesuisse ];
+  };
+})
