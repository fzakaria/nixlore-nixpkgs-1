From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] synadm: split out of matrix-synapse package
Date: Sun, 16 Feb 2025 20:53:28 +0000
Message-ID: <382659.patch.4c59a99bba2b@nixpkgs.nixlore.dev>
In-Reply-To: <382659@nixpkgs.nixlore.dev>
References: <382659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382659/commits/4c59a99bba2b9c07535f2020a2d8f3107c0f1992
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synadm/package.nix            | 49 +++++++++++++++++++
 pkgs/servers/matrix-synapse/tools/default.nix |  2 -
 pkgs/servers/matrix-synapse/tools/synadm.nix  | 49 -------------------
 pkgs/top-level/aliases.nix                    |  3 ++
 4 files changed, 52 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/sy/synadm/package.nix
 delete mode 100644 pkgs/servers/matrix-synapse/tools/synadm.nix

diff --git a/pkgs/by-name/sy/synadm/package.nix b/pkgs/by-name/sy/synadm/package.nix
new file mode 100644
index 000000000000..bb932252c771
--- /dev/null
+++ b/pkgs/by-name/sy/synadm/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  python3,
+  fetchPypi,
+  nix-update-script,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "synadm";
+  version = "0.46.1";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-EjV3zTd6VAemNS/mD19Caw9SQZW1qs4+07wRxfVq++g=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    click
+    click-option-group
+    dnspython
+    tabulate
+    pyyaml
+    requests
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    export HOME=$TMPDIR
+    $out/bin/synadm -h > /dev/null
+    runHook postCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Command line admin tool for Synapse";
+    mainProgram = "synadm";
+    longDescription = ''
+      A CLI tool to help admins of Matrix Synapse homeservers
+      conveniently issue commands available via its admin API's
+      (element-hq/synapse@master/docs/admin_api)
+    '';
+    changelog = "https://github.com/JOJ0/synadm/releases/tag/v${version}";
+    homepage = "https://github.com/JOJ0/synadm";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/servers/matrix-synapse/tools/default.nix b/pkgs/servers/matrix-synapse/tools/default.nix
index 6f7f4e2e7b30..101711283297 100644
--- a/pkgs/servers/matrix-synapse/tools/default.nix
+++ b/pkgs/servers/matrix-synapse/tools/default.nix
@@ -1,6 +1,4 @@
 { callPackage }:
 {
   rust-synapse-compress-state = callPackage ./rust-synapse-compress-state { };
-
-  synadm = callPackage ./synadm.nix { };
 }
diff --git a/pkgs/servers/matrix-synapse/tools/synadm.nix b/pkgs/servers/matrix-synapse/tools/synadm.nix
deleted file mode 100644
index bb932252c771..000000000000
--- a/pkgs/servers/matrix-synapse/tools/synadm.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  python3,
-  fetchPypi,
-  nix-update-script,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "synadm";
-  version = "0.46.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-EjV3zTd6VAemNS/mD19Caw9SQZW1qs4+07wRxfVq++g=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    click
-    click-option-group
-    dnspython
-    tabulate
-    pyyaml
-    requests
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-    export HOME=$TMPDIR
-    $out/bin/synadm -h > /dev/null
-    runHook postCheck
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Command line admin tool for Synapse";
-    mainProgram = "synadm";
-    longDescription = ''
-      A CLI tool to help admins of Matrix Synapse homeservers
-      conveniently issue commands available via its admin API's
-      (element-hq/synapse@master/docs/admin_api)
-    '';
-    changelog = "https://github.com/JOJ0/synadm/releases/tag/v${version}";
-    homepage = "https://github.com/JOJ0/synadm";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1f24eadb8713..bedb0aebf336 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -867,6 +867,9 @@ mapAliases {
   matomo-beta = throw "matomo-beta has been removed as it mostly just pointed to the latest matomo release, use `matomo.overrideAttrs` to access a specific beta version instead"; # Added 2025-01-15
   matrique = throw "'matrique' has been renamed to/replaced by 'spectral'"; # Converted to throw 2024-10-17
   matrix-sliding-sync = throw "matrix-sliding-sync has been removed as matrix-synapse 114.0 and later covers its functionality"; # Added 2024-10-20
+  matrix-synapse-tools = recurseIntoAttrs {
+    synadm = lib.warnOnInstantiate "`matrix-synapse-tools.synadm` has been renamed to `synadm`" synadm;
+  }; # Added 2025-02-20
   maui-nota = libsForQt5.mauiPackages.nota; # added 2022-05-17
   maui-shell = throw "maui-shell has been removed from nixpkgs, it was broken"; # Added 2024-07-15
   mcomix3 = mcomix; # Added 2022-06-05
