From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] lima: refactor and modernize
Date: Sun, 08 Jun 2025 19:21:30 +0000
Message-ID: <415093.patch.f89d3cfe2f0d@nixpkgs.nixlore.dev>
In-Reply-To: <415093@nixpkgs.nixlore.dev>
References: <415093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415093/commits/f89d3cfe2f0d6a82752643375ce8572f363ab0a4
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Prefer finalAttrs
- Prefer writableTmpDirAsHomeHook
- Update meta.description
  Lima considers Linux users.
  The latest README emphasizes WSL2-like features.
- Move to by-name
- Update comment about versionCheckHook
- Simplify version check code
---
 .../virtualization/lima/default.nix           | 95 -------------------
 pkgs/by-name/li/lima/package.nix              | 94 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 94 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/lima/default.nix
 create mode 100644 pkgs/by-name/li/lima/package.nix

diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
deleted file mode 100644
index 6337a7a7749c..000000000000
--- a/pkgs/applications/virtualization/lima/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  qemu,
-  sigtool,
-  makeWrapper,
-  nix-update-script,
-  apple-sdk_15,
-  lima,
-}:
-
-buildGoModule rec {
-  pname = "lima";
-  version = "1.0.7";
-
-  src = fetchFromGitHub {
-    owner = "lima-vm";
-    repo = "lima";
-    rev = "v${version}";
-    hash = "sha256-pwSLQlYPJNzvXuW6KLmQoaafQyf3o6fjVAfKe9RJ3UE=";
-  };
-
-  vendorHash = "sha256-JxrUX22yNb5/tZIBWDiBaMLOpEnOk+2lZdpzCjjqO4E=";
-
-  nativeBuildInputs = [
-    makeWrapper
-    installShellFiles
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ sigtool ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail 'codesign -f -v --entitlements vz.entitlements -s -' 'codesign -f --entitlements vz.entitlements -s -'
-  '';
-
-  # It attaches entitlements with codesign and strip removes those,
-  # voiding the entitlements and making it non-operational.
-  dontStrip = stdenv.hostPlatform.isDarwin;
-
-  buildPhase = ''
-    runHook preBuild
-    make "VERSION=v${version}" "CC=${stdenv.cc.targetPrefix}cc" binaries
-    runHook postBuild
-  '';
-
-  preCheck = ''
-    # Workaround for: could not create "/homeless-shelter/.lima/_config" directory: mkdir /homeless-shelter: permission denied
-    export LIMA_HOME="$(mktemp -d)"
-  '';
-
-  installPhase =
-    ''
-      runHook preInstall
-      mkdir -p $out
-      cp -r _output/* $out
-      wrapProgram $out/bin/limactl \
-        --prefix PATH : ${lib.makeBinPath [ qemu ]}
-    ''
-    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      installShellCompletion --cmd limactl \
-        --bash <($out/bin/limactl completion bash) \
-        --fish <($out/bin/limactl completion fish) \
-        --zsh <($out/bin/limactl completion zsh)
-    ''
-    + ''
-      runHook postInstall
-    '';
-
-  doInstallCheck = true;
-  # Workaround for: "panic: $HOME is not defined" at https://github.com/lima-vm/lima/blob/cb99e9f8d01ebb82d000c7912fcadcd87ec13ad5/pkg/limayaml/defaults.go#L53
-  # Don't use versionCheckHook for this package. It cannot inject environment variables.
-  installCheckPhase = ''
-    if [[ "$(HOME="$(mktemp -d)" "$out/bin/limactl" --version | cut -d ' ' -f 3)" == "${version}" ]]; then
-      echo '${pname} smoke check passed'
-    else
-      echo '${pname} smoke check failed'
-      return 1
-    fi
-    USER=nix $out/bin/limactl validate templates/default.yaml
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://github.com/lima-vm/lima";
-    description = "Linux virtual machines (on macOS, in most cases)";
-    changelog = "https://github.com/lima-vm/lima/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ anhduy ];
-  };
-}
diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
new file mode 100644
index 000000000000..90a6790cf340
--- /dev/null
+++ b/pkgs/by-name/li/lima/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  qemu,
+  darwin,
+  makeWrapper,
+  nix-update-script,
+  apple-sdk_15,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "lima";
+  version = "1.0.7";
+
+  src = fetchFromGitHub {
+    owner = "lima-vm";
+    repo = "lima";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pwSLQlYPJNzvXuW6KLmQoaafQyf3o6fjVAfKe9RJ3UE";
+  };
+
+  vendorHash = "sha256-JxrUX22yNb5/tZIBWDiBaMLOpEnOk+2lZdpzCjjqO4E=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'codesign -f -v --entitlements vz.entitlements -s -' 'codesign -f --entitlements vz.entitlements -s -'
+  '';
+
+  # It attaches entitlements with codesign and strip removes those,
+  # voiding the entitlements and making it non-operational.
+  dontStrip = stdenv.hostPlatform.isDarwin;
+
+  buildPhase = ''
+    runHook preBuild
+    make "VERSION=v${finalAttrs.version}" "CC=${stdenv.cc.targetPrefix}cc" binaries
+    runHook postBuild
+  '';
+
+  nativeCheckInputs = [
+    # Workaround for: could not create "/homeless-shelter/.lima/_config" directory: mkdir /homeless-shelter: permission denied
+    writableTmpDirAsHomeHook
+  ];
+
+  installPhase =
+    ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r _output/* $out
+      wrapProgram $out/bin/limactl \
+        --prefix PATH : ${lib.makeBinPath [ qemu ]}
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd limactl \
+        --bash <($out/bin/limactl completion bash) \
+        --fish <($out/bin/limactl completion fish) \
+        --zsh <($out/bin/limactl completion zsh)
+    ''
+    + ''
+      runHook postInstall
+    '';
+
+  nativeInstallCheckInputs = [
+    # Workaround for: "panic: $HOME is not defined" at https://github.com/lima-vm/lima/blob/cb99e9f8d01ebb82d000c7912fcadcd87ec13ad5/pkg/limayaml/defaults.go#L53
+    writableTmpDirAsHomeHook
+  ];
+  doInstallCheck = true;
+
+  # Don't use versionCheckHook for this package until Env solutions like #403971 or #411609 are available on the master branch.
+  installCheckPhase = ''
+    [[ "$("$out/bin/limactl" --version | cut -d ' ' -f 3)" == "${finalAttrs.version}" ]]
+    USER=nix $out/bin/limactl validate templates/default.yaml
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/lima-vm/lima";
+    description = "Linux virtual machines with automatic file sharing and port forwarding";
+    changelog = "https://github.com/lima-vm/lima/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ anhduy ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f2545fc9ec4..3251e55d8945 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16186,10 +16186,6 @@ with pkgs;
 
   utsushi-networkscan = callPackage ../misc/drivers/utsushi/networkscan.nix { };
 
-  lima = callPackage ../applications/virtualization/lima {
-    inherit (darwin) sigtool;
-  };
-
   image_optim = callPackage ../applications/graphics/image_optim { inherit (nodePackages) svgo; };
 
   # using the new configuration style proposal which is unstable
