From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clink: init at 2024.12.07-unstable-2026-09-11
Date: Tue, 08 Jul 2025 01:13:48 +0000
Message-ID: <423352.patch.f29c1d4e2b3d@nixpkgs.nixlore.dev>
In-Reply-To: <423352@nixpkgs.nixlore.dev>
References: <423352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423352/commits/f29c1d4e2b3dedaf1a1ec9a236fa2d4c619ca6c1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clink/package.nix | 92 +++++++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/cl/clink/package.nix

diff --git a/pkgs/by-name/cl/clink/package.nix b/pkgs/by-name/cl/clink/package.nix
new file mode 100644
index 000000000000..aa1b3564a605
--- /dev/null
+++ b/pkgs/by-name/cl/clink/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  xxd,
+  libllvm,
+  libclang,
+  sqlite,
+  python3,
+  makeBinaryWrapper,
+  vim,
+  which,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "clink";
+  version = "2024.12.07-unstable-2026-09-11";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Smattr";
+    repo = "clink";
+    rev = "ad530fffe3f65df8c464f697d205c9c28d996cae";
+    hash = "sha256-QEVDgByQV26ershttx0gDMqkssKKPLcyI6oRAHGBFQ4=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace libclink/CMakeLists.txt libclink/vimcat/libvimcat/CMakeLists.txt \
+      --replace-fail 'COMMAND /usr/bin/env true' 'COMMAND true'
+
+    patchShebangs --build libclink/src libclink/vimcat/libvimcat/src
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    xxd
+    libllvm
+    sqlite
+    python3
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    libclang
+    sqlite
+    # Interpreter for the installed clink-repl and clink-vim scripts
+    python3
+  ];
+
+  # Clink refuses to run unless `which vim` succeeds
+  postInstall = ''
+    wrapProgram $out/bin/clink \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          vim
+          which
+        ]
+      }
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  # Upstream reports the last tag
+  preVersionCheck = ''
+    version=${lib.head (lib.splitString "-" finalAttrs.version)}
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Modern re-implementation of Cscope";
+    longDescription = ''
+      When working in a large, complex C/C++ code base, an invaluable
+      navigation tool is Cscope. However, Cscope is showing its age
+      and has some issues that prevent it from being the perfect
+      assistant. Clink aims to bring the Cscope experience into the
+      twenty-first century.
+    '';
+    homepage = "https://github.com/Smattr/clink";
+    changelog = "https://github.com/Smattr/clink/blob/${finalAttrs.src.rev}/CHANGELOG.rst";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "clink";
+    platforms = lib.platforms.unix;
+  };
+})
