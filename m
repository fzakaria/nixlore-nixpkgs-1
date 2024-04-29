From: "aviac" <aviac@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radiance: init at 5.4
Date: Mon, 29 Apr 2024 08:12:51 +0000
Message-ID: <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
In-Reply-To: <307683@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683/commits/be8664b55598843a6137e1e1eaae831143726e26
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radiance/package.nix | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ra/radiance/package.nix

diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
new file mode 100644
index 000000000000..afbf754d9628
--- /dev/null
+++ b/pkgs/by-name/ra/radiance/package.nix
@@ -0,0 +1,47 @@
+{
+  cmake,
+  fetchFromGitHub,
+  runCommand,
+  lib,
+  libGLU,
+  stdenv,
+  libX11,
+  tcsh,
+  tk,
+}:
+let
+  csh = runCommand "csh" { } ''
+    mkdir -p $out/bin
+    ln -s ${lib.getExe tcsh} $out/bin/csh
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "radiance";
+  version = "5.4";
+
+  src = fetchFromGitHub {
+    owner = "LBNL-ETA";
+    repo = "radiance";
+    rev = "refs/tags/rad${lib.versions.major finalAttrs.version}R${lib.versions.minor finalAttrs.version}";
+    hash = "sha256-21lVWqO8uJefnm/dyfrjQJYbGck0fIRr2j0A+7WlZbM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    csh # for some custom scripting in the repo
+    tk # for wish
+  ];
+
+  buildInputs = [
+    libGLU
+    libX11
+  ];
+
+  meta = {
+    description = "Validated Lighting Simulation Tool";
+    homepage = "https://github.com/LBNL-ETA/Radiance";
+    license = lib.licenses.radiance;
+    maintainers = with lib.maintainers; [ robwalt ];
+    mainProgram = "rad";
+  };
+})
