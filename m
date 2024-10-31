From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pritunl-client: migrate to pkgs/by-name
Date: Thu, 31 Oct 2024 10:45:03 +0000
Message-ID: <352578.patch.5bbcb3e8d6ff@nixpkgs.nixlore.dev>
In-Reply-To: <352578@nixpkgs.nixlore.dev>
References: <352578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352578/commits/5bbcb3e8d6ffb794fe6feabbeb8bff4d2cf32265
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pritunl-client/package.nix    | 147 ++++++++++++++++++
 .../networking/pritunl-client/default.nix     | 147 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 147 insertions(+), 149 deletions(-)
 create mode 100644 pkgs/by-name/pr/pritunl-client/package.nix
 delete mode 100644 pkgs/tools/networking/pritunl-client/default.nix

diff --git a/pkgs/by-name/pr/pritunl-client/package.nix b/pkgs/by-name/pr/pritunl-client/package.nix
new file mode 100644
index 000000000000..28389dcc6c74
--- /dev/null
+++ b/pkgs/by-name/pr/pritunl-client/package.nix
@@ -0,0 +1,147 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, nix-update-script
+, runtimeShell
+, runCommand
+, makeWrapper
+, installShellFiles
+, buildGoModule
+, coreutils
+, which
+, gnugrep
+, gnused
+, openresolv
+, systemd
+, iproute2
+, openvpn
+, electron
+}: let
+  version = "1.3.4066.51";
+  src = fetchFromGitHub {
+    owner = "pritunl";
+    repo = "pritunl-client-electron";
+    rev = version;
+    sha256 = "sha256-yoPpDOcTv3kBTHscYn//KseZpfj1HArInODSxPKOFXY=";
+  };
+
+  cli = buildGoModule {
+    pname = "pritunl-cli";
+    inherit version src;
+
+    modRoot = "cli";
+    vendorHash = "sha256-wwPgyIo14zpA+oCJH0CQ4+7zyP+Itxbd6S0P7t01wBw=";
+
+    postInstall = ''
+      mv $out/bin/cli $out/bin/pritunl-client
+    '';
+    passthru.updateScript = nix-update-script { };
+  };
+
+  service = buildGoModule {
+    pname = "pritunl-client-service";
+    inherit version src;
+
+    modRoot = "service";
+    vendorHash = "sha256-uy8+R4l3e4YAWMxWWbVHhkwxvbOsY5PF7fs1dVyMIAg=";
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    postPatch = ''
+      sed -Ei service/connection/scripts.go \
+        -e 's|#!\s*(/usr)?/bin/(env )?bash\b|#! ${runtimeShell}|g'
+    '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+      sed -Ei service/connection/scripts.go \
+        -e 's|(/usr)?/s?bin/busctl\b|busctl|g' \
+        -e 's|(/usr)?/s?bin/resolvectl\b|resolvectl|g' \
+        -e 's|(/usr)?/s?bin/ip\b|ip|g'
+    '';
+
+    postInstall = ''
+      mv $out/bin/service $out/bin/pritunl-client-service
+    '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+      mkdir -p $out/lib/systemd/system/
+      cp $src/resources_linux/pritunl-client.service $out/lib/systemd/system/
+      substituteInPlace $out/lib/systemd/system/pritunl-client.service \
+        --replace-warn "/usr" "$out"
+    '';
+
+    postFixup = let
+      hookScriptsDeps = [
+        coreutils
+        which
+        gnused
+        gnugrep
+      ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+        openresolv
+        systemd
+        iproute2
+      ];
+      openvpn-wrapped = runCommand "openvpn-wrapped" {
+        nativeBuildInputs = [ makeWrapper ];
+      } ''
+        mkdir -p $out/bin
+        makeWrapper ${openvpn}/bin/openvpn $out/bin/openvpn \
+          --prefix PATH : ${lib.makeBinPath hookScriptsDeps} \
+          --add-flags "--setenv PATH \$PATH"
+      '';
+    in lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram $out/bin/pritunl-client-service \
+        --prefix PATH : "${lib.makeBinPath ([ openvpn-wrapped ])}"
+    '';
+    passthru.updateScript = nix-update-script { };
+  };
+in stdenv.mkDerivation {
+  pname = "pritunl-client";
+  inherit version src;
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin/
+    ln -s ${cli}/bin/pritunl-client $out/bin/
+    ln -s ${service}/bin/pritunl-client-service $out/bin/
+
+    mkdir -p $out/lib/
+    cp -r client $out/lib/pritunl_client_electron
+
+    makeWrapper ${electron}/bin/electron $out/bin/pritunl-client-electron \
+      --add-flags $out/lib/pritunl_client_electron
+
+  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/lib/systemd/system/
+    ln -s ${service}/lib/systemd/system/pritunl-client.service $out/lib/systemd/system/
+
+    mkdir -p $out/share/icons/
+    cp -r resources_linux/icons $out/share/icons/hicolor
+
+    mkdir -p $out/share/applications/
+    cp resources_linux/pritunl-client-electron.desktop $out/share/applications/
+    substituteInPlace $out/share/applications/pritunl-client-electron.desktop \
+      --replace-fail "/usr/lib/pritunl_client_electron/Pritunl" "$out/bin/pritunl-client-electron"
+  '' + ''
+    # install shell completions for pritunl-client
+    installShellCompletion --cmd pritunl-client \
+      --bash <($out/bin/pritunl-client completion bash) \
+      --fish <($out/bin/pritunl-client completion fish) \
+      --zsh <($out/bin/pritunl-client completion zsh)
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+  meta = with lib; {
+    description = "Pritunl OpenVPN client";
+    homepage = "https://client.pritunl.com/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ minizilla andrevmatos ];
+  };
+}
diff --git a/pkgs/tools/networking/pritunl-client/default.nix b/pkgs/tools/networking/pritunl-client/default.nix
deleted file mode 100644
index 28389dcc6c74..000000000000
--- a/pkgs/tools/networking/pritunl-client/default.nix
+++ /dev/null
@@ -1,147 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, nix-update-script
-, runtimeShell
-, runCommand
-, makeWrapper
-, installShellFiles
-, buildGoModule
-, coreutils
-, which
-, gnugrep
-, gnused
-, openresolv
-, systemd
-, iproute2
-, openvpn
-, electron
-}: let
-  version = "1.3.4066.51";
-  src = fetchFromGitHub {
-    owner = "pritunl";
-    repo = "pritunl-client-electron";
-    rev = version;
-    sha256 = "sha256-yoPpDOcTv3kBTHscYn//KseZpfj1HArInODSxPKOFXY=";
-  };
-
-  cli = buildGoModule {
-    pname = "pritunl-cli";
-    inherit version src;
-
-    modRoot = "cli";
-    vendorHash = "sha256-wwPgyIo14zpA+oCJH0CQ4+7zyP+Itxbd6S0P7t01wBw=";
-
-    postInstall = ''
-      mv $out/bin/cli $out/bin/pritunl-client
-    '';
-    passthru.updateScript = nix-update-script { };
-  };
-
-  service = buildGoModule {
-    pname = "pritunl-client-service";
-    inherit version src;
-
-    modRoot = "service";
-    vendorHash = "sha256-uy8+R4l3e4YAWMxWWbVHhkwxvbOsY5PF7fs1dVyMIAg=";
-
-    nativeBuildInputs = [ makeWrapper ];
-
-    postPatch = ''
-      sed -Ei service/connection/scripts.go \
-        -e 's|#!\s*(/usr)?/bin/(env )?bash\b|#! ${runtimeShell}|g'
-    '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-      sed -Ei service/connection/scripts.go \
-        -e 's|(/usr)?/s?bin/busctl\b|busctl|g' \
-        -e 's|(/usr)?/s?bin/resolvectl\b|resolvectl|g' \
-        -e 's|(/usr)?/s?bin/ip\b|ip|g'
-    '';
-
-    postInstall = ''
-      mv $out/bin/service $out/bin/pritunl-client-service
-    '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-      mkdir -p $out/lib/systemd/system/
-      cp $src/resources_linux/pritunl-client.service $out/lib/systemd/system/
-      substituteInPlace $out/lib/systemd/system/pritunl-client.service \
-        --replace-warn "/usr" "$out"
-    '';
-
-    postFixup = let
-      hookScriptsDeps = [
-        coreutils
-        which
-        gnused
-        gnugrep
-      ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-        openresolv
-        systemd
-        iproute2
-      ];
-      openvpn-wrapped = runCommand "openvpn-wrapped" {
-        nativeBuildInputs = [ makeWrapper ];
-      } ''
-        mkdir -p $out/bin
-        makeWrapper ${openvpn}/bin/openvpn $out/bin/openvpn \
-          --prefix PATH : ${lib.makeBinPath hookScriptsDeps} \
-          --add-flags "--setenv PATH \$PATH"
-      '';
-    in lib.optionalString stdenv.hostPlatform.isLinux ''
-      wrapProgram $out/bin/pritunl-client-service \
-        --prefix PATH : "${lib.makeBinPath ([ openvpn-wrapped ])}"
-    '';
-    passthru.updateScript = nix-update-script { };
-  };
-in stdenv.mkDerivation {
-  pname = "pritunl-client";
-  inherit version src;
-
-  dontBuild = true;
-  dontConfigure = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    installShellFiles
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin/
-    ln -s ${cli}/bin/pritunl-client $out/bin/
-    ln -s ${service}/bin/pritunl-client-service $out/bin/
-
-    mkdir -p $out/lib/
-    cp -r client $out/lib/pritunl_client_electron
-
-    makeWrapper ${electron}/bin/electron $out/bin/pritunl-client-electron \
-      --add-flags $out/lib/pritunl_client_electron
-
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-    mkdir -p $out/lib/systemd/system/
-    ln -s ${service}/lib/systemd/system/pritunl-client.service $out/lib/systemd/system/
-
-    mkdir -p $out/share/icons/
-    cp -r resources_linux/icons $out/share/icons/hicolor
-
-    mkdir -p $out/share/applications/
-    cp resources_linux/pritunl-client-electron.desktop $out/share/applications/
-    substituteInPlace $out/share/applications/pritunl-client-electron.desktop \
-      --replace-fail "/usr/lib/pritunl_client_electron/Pritunl" "$out/bin/pritunl-client-electron"
-  '' + ''
-    # install shell completions for pritunl-client
-    installShellCompletion --cmd pritunl-client \
-      --bash <($out/bin/pritunl-client completion bash) \
-      --fish <($out/bin/pritunl-client completion fish) \
-      --zsh <($out/bin/pritunl-client completion zsh)
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
-  meta = with lib; {
-    description = "Pritunl OpenVPN client";
-    homepage = "https://client.pritunl.com/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ minizilla andrevmatos ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78432a806ea6..360e2f79c391 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11305,8 +11305,6 @@ with pkgs;
 
   prettyping = callPackage ../tools/networking/prettyping { };
 
-  pritunl-client = callPackage ../tools/networking/pritunl-client { };
-
   pritunl-ssh = callPackage ../tools/networking/pritunl-ssh { };
 
   profile-cleaner = callPackage ../tools/misc/profile-cleaner { };
