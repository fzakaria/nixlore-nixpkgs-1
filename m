From: "diadatp" <git@diadatp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nstool: init at 1.9.0
Date: Sun, 28 Jul 2024 19:15:25 +0000
Message-ID: <330710.patch.3f900de54047@nixpkgs.nixlore.dev>
In-Reply-To: <330710@nixpkgs.nixlore.dev>
References: <330710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330710/commits/3f900de54047c932b67c226980669ac4c394e254
X-GitHub-Login: diadatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nstool/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ns/nstool/package.nix

diff --git a/pkgs/by-name/ns/nstool/package.nix b/pkgs/by-name/ns/nstool/package.nix
new file mode 100644
index 000000000000..d8da97e3c2de
--- /dev/null
+++ b/pkgs/by-name/ns/nstool/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nstool";
+  version = "1.9.0";
+
+  src = fetchFromGitHub {
+    owner = "jakcron";
+    repo = "nstool";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-NGuosc4Vwc4WA+b7mtn2WyJFPI4xfx/vJsd8S58js+U=";
+    fetchSubmodules = true;
+  };
+
+  preBuild = ''
+    make deps
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -v bin/nstool $out/bin
+  '';
+
+  meta = {
+    description = "General purpose reading/extraction tool for Nintendo Switch file formats";
+    homepage = "https://github.com/jakcron/nstool";
+    license = lib.licenses.mit;
+    mainProgram = "nstool";
+    maintainers = with lib.maintainers; [ diadatp ];
+    platforms = lib.platforms.unix;
+  };
+})
