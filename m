From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] netbird: move to `pkgs/by-name`
Date: Tue, 18 Mar 2025 15:17:14 +0000
Message-ID: <390989.patch.bf3c5bd06a42@nixpkgs.nixlore.dev>
In-Reply-To: <390989@nixpkgs.nixlore.dev>
References: <390989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390989/commits/bf3c5bd06a42996681037904eb84a0be5acc9d36
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbird-ui/package.nix    |   5 +
 pkgs/by-name/ne/netbird/package.nix       | 131 +++++++++++++++++++++
 pkgs/tools/networking/netbird/default.nix | 135 ----------------------
 pkgs/top-level/all-packages.nix           |   9 --
 4 files changed, 136 insertions(+), 144 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbird-ui/package.nix
 create mode 100644 pkgs/by-name/ne/netbird/package.nix
 delete mode 100644 pkgs/tools/networking/netbird/default.nix

diff --git a/pkgs/by-name/ne/netbird-ui/package.nix b/pkgs/by-name/ne/netbird-ui/package.nix
new file mode 100644
index 000000000000..8a5ad19846b0
--- /dev/null
+++ b/pkgs/by-name/ne/netbird-ui/package.nix
@@ -0,0 +1,5 @@
+{ netbird }:
+
+netbird.override {
+  ui = true;
+}
diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
new file mode 100644
index 000000000000..cae98cf4903a
--- /dev/null
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -0,0 +1,131 @@
+{
+  stdenv,
+  lib,
+  nixosTests,
+  nix-update-script,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  gtk3,
+  libayatana-appindicator,
+  libX11,
+  libXcursor,
+  libXxf86vm,
+  darwin,
+  ui ? false,
+  netbird-ui,
+  versionCheckHook,
+}:
+let
+  modules =
+    if ui then
+      {
+        "client/ui" = "netbird-ui";
+      }
+    else
+      {
+        client = "netbird";
+        management = "netbird-mgmt";
+        signal = "netbird-signal";
+      };
+in
+buildGoModule rec {
+  pname = "netbird";
+  version = "0.38.2";
+
+  src = fetchFromGitHub {
+    owner = "netbirdio";
+    repo = "netbird";
+    tag = "v${version}";
+    hash = "sha256-8uxRR8XkomUB9dMN9h1M4/K09wxy5E+XhXVbNc0g6xQ=";
+  };
+
+  vendorHash = "sha256-m5ou5p2/ubDDMLr0M2F+9qgkqKjhXRJ6HpizwxJhmtU=";
+
+  nativeBuildInputs = [ installShellFiles ] ++ lib.optional ui pkg-config;
+
+  buildInputs =
+    lib.optionals (stdenv.hostPlatform.isLinux && ui) [
+      gtk3
+      libayatana-appindicator
+      libX11
+      libXcursor
+      libXxf86vm
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && ui) [
+      darwin.apple_sdk.frameworks.Cocoa
+      darwin.apple_sdk.frameworks.IOKit
+      darwin.apple_sdk.frameworks.Kernel
+      darwin.apple_sdk.frameworks.UserNotifications
+      darwin.apple_sdk.frameworks.WebKit
+    ];
+
+  subPackages = lib.attrNames modules;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/netbirdio/netbird/version.version=${version}"
+    "-X main.builtBy=nix"
+  ];
+
+  # needs network access
+  doCheck = false;
+
+  postPatch = ''
+    # make it compatible with systemd's RuntimeDirectory
+    substituteInPlace client/cmd/root.go \
+      --replace-fail 'unix:///var/run/netbird.sock' 'unix:///var/run/netbird/sock'
+    substituteInPlace client/ui/client_ui.go \
+      --replace-fail 'unix:///var/run/netbird.sock' 'unix:///var/run/netbird/sock'
+  '';
+
+  postInstall =
+    lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (
+        module: binary:
+        ''
+          mv $out/bin/${lib.last (lib.splitString "/" module)} $out/bin/${binary}
+        ''
+        + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform && !ui) ''
+          installShellCompletion --cmd ${binary} \
+            --bash <($out/bin/${binary} completion bash) \
+            --fish <($out/bin/${binary} completion fish) \
+            --zsh <($out/bin/${binary} completion zsh)
+        ''
+      ) modules
+    )
+    + lib.optionalString (stdenv.hostPlatform.isLinux && ui) ''
+      install -Dm644 "$src/client/ui/assets/netbird-systemtray-connected.png" "$out/share/pixmaps/netbird.png"
+      install -Dm644 "$src/client/ui/build/netbird.desktop" "$out/share/applications/netbird.desktop"
+
+      substituteInPlace $out/share/applications/netbird.desktop \
+        --replace-fail "Exec=/usr/bin/netbird-ui" "Exec=$out/bin/netbird-ui"
+    '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru = {
+    tests.netbird = nixosTests.netbird;
+    tests.netbird-ui = netbird-ui;
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    homepage = "https://netbird.io";
+    changelog = "https://github.com/netbirdio/netbird/releases/tag/v${version}";
+    description = "Connect your devices into a single secure private WireGuard®-based mesh network with SSO/MFA and simple access controls";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [
+      vrifox
+      saturn745
+    ];
+    mainProgram = if ui then "netbird-ui" else "netbird";
+  };
+}
diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
deleted file mode 100644
index 359a6c46ff91..000000000000
--- a/pkgs/tools/networking/netbird/default.nix
+++ /dev/null
@@ -1,135 +0,0 @@
-{
-  stdenv,
-  lib,
-  nixosTests,
-  nix-update-script,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  pkg-config,
-  gtk3,
-  libayatana-appindicator,
-  libX11,
-  libXcursor,
-  libXxf86vm,
-  Cocoa,
-  IOKit,
-  Kernel,
-  UserNotifications,
-  WebKit,
-  ui ? false,
-  netbird-ui,
-  versionCheckHook,
-}:
-let
-  modules =
-    if ui then
-      {
-        "client/ui" = "netbird-ui";
-      }
-    else
-      {
-        client = "netbird";
-        management = "netbird-mgmt";
-        signal = "netbird-signal";
-      };
-in
-buildGoModule rec {
-  pname = "netbird";
-  version = "0.38.2";
-
-  src = fetchFromGitHub {
-    owner = "netbirdio";
-    repo = "netbird";
-    tag = "v${version}";
-    hash = "sha256-8uxRR8XkomUB9dMN9h1M4/K09wxy5E+XhXVbNc0g6xQ=";
-  };
-
-  vendorHash = "sha256-m5ou5p2/ubDDMLr0M2F+9qgkqKjhXRJ6HpizwxJhmtU=";
-
-  nativeBuildInputs = [ installShellFiles ] ++ lib.optional ui pkg-config;
-
-  buildInputs =
-    lib.optionals (stdenv.hostPlatform.isLinux && ui) [
-      gtk3
-      libayatana-appindicator
-      libX11
-      libXcursor
-      libXxf86vm
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && ui) [
-      Cocoa
-      IOKit
-      Kernel
-      UserNotifications
-      WebKit
-    ];
-
-  subPackages = lib.attrNames modules;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/netbirdio/netbird/version.version=${version}"
-    "-X main.builtBy=nix"
-  ];
-
-  # needs network access
-  doCheck = false;
-
-  postPatch = ''
-    # make it compatible with systemd's RuntimeDirectory
-    substituteInPlace client/cmd/root.go \
-      --replace-fail 'unix:///var/run/netbird.sock' 'unix:///var/run/netbird/sock'
-    substituteInPlace client/ui/client_ui.go \
-      --replace-fail 'unix:///var/run/netbird.sock' 'unix:///var/run/netbird/sock'
-  '';
-
-  postInstall =
-    lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (
-        module: binary:
-        ''
-          mv $out/bin/${lib.last (lib.splitString "/" module)} $out/bin/${binary}
-        ''
-        + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform && !ui) ''
-          installShellCompletion --cmd ${binary} \
-            --bash <($out/bin/${binary} completion bash) \
-            --fish <($out/bin/${binary} completion fish) \
-            --zsh <($out/bin/${binary} completion zsh)
-        ''
-      ) modules
-    )
-    + lib.optionalString (stdenv.hostPlatform.isLinux && ui) ''
-      install -Dm644 "$src/client/ui/assets/netbird-systemtray-connected.png" "$out/share/pixmaps/netbird.png"
-      install -Dm644 "$src/client/ui/build/netbird.desktop" "$out/share/applications/netbird.desktop"
-
-      substituteInPlace $out/share/applications/netbird.desktop \
-        --replace-fail "Exec=/usr/bin/netbird-ui" "Exec=$out/bin/netbird-ui"
-    '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
-  versionCheckProgramArg = "version";
-  doInstallCheck = true;
-
-  passthru = {
-    tests.netbird = nixosTests.netbird;
-    tests.netbird-ui = netbird-ui;
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    homepage = "https://netbird.io";
-    changelog = "https://github.com/netbirdio/netbird/releases/tag/v${version}";
-    description = "Connect your devices into a single secure private WireGuard®-based mesh network with SSO/MFA and simple access controls";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [
-      vrifox
-      saturn745
-    ];
-    mainProgram = if ui then "netbird-ui" else "netbird";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd88b71e0c53..d09ddabc0cd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2817,15 +2817,6 @@ with pkgs;
 
   libotf = callPackage ../tools/inputmethods/m17n-lib/otf.nix { };
 
-  netbird = callPackage ../tools/networking/netbird {
-    inherit (darwin.apple_sdk.frameworks) Cocoa IOKit Kernel UserNotifications WebKit;
-    inherit buildGoModule;
-  };
-
-  netbird-ui = netbird.override {
-    ui = true;
-  };
-
   skkDictionaries = callPackages ../tools/inputmethods/skk/skk-dicts { };
 
   ibus = callPackage ../tools/inputmethods/ibus { };
