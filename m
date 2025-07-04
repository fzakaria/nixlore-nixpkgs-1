From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c99sh: init at 1.1.1
Date: Fri, 04 Jul 2025 06:35:47 +0000
Message-ID: <422311.patch.f3c54e43babe@nixpkgs.nixlore.dev>
In-Reply-To: <422311@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311/commits/f3c54e43babe6577640873769acbc0b236581a0d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c9/c99sh/package.nix | 88 +++++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/c9/c99sh/package.nix

diff --git a/pkgs/by-name/c9/c99sh/package.nix b/pkgs/by-name/c9/c99sh/package.nix
new file mode 100644
index 000000000000..ad578c879673
--- /dev/null
+++ b/pkgs/by-name/c9/c99sh/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  patsh,
+  bashNonInteractive,
+  pkg-config,
+  gcc,
+  gsl,
+  targetPackages,
+  cc ? targetPackages.stdenv.cc,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "c99sh";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "RhysU";
+    repo = "c99sh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nLq6J1PRROTOSvScyyXUqwtj10MEfQCHC8YYNd+JxkA=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ patsh ];
+
+  # Used by `patsh`
+  buildInputs = [
+    bashNonInteractive
+    pkg-config
+  ];
+
+  postPatch = ''
+    patsh c99sh \
+      --force --store-dir ${builtins.storeDir} --path "$HOST_PATH"
+
+    patchShebangs .
+
+    substituteInPlace c99sh \
+      --replace-fail -cc -${lib.getExe' cc "cc"} \
+      --replace-fail -c++ -${lib.getExe' cc "c++"}
+  '';
+
+  # FIXME: `patchShebangs` doesn't function in cross-builds
+  doCheck = !stdenvNoCC.hostPlatform.isDarwin;
+
+  nativeCheckInputs = [
+    pkg-config
+    gcc
+  ];
+
+  checkInputs = [ gsl ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    ./tests
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir --parents $out/bin
+    cp --no-dereference c*sh $out/bin # c11sh and cxxsh
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Shebang-friendly script for \"interpreting\" C files";
+    longDescription = ''
+      Shebang-friendly script for \"interpreting\" single C99, C11,
+      and C++ files, including rcfile support
+    '';
+    homepage = "https://github.com/RhysU/c99sh";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "c99sh";
+    platforms = lib.platforms.all;
+  };
+})
