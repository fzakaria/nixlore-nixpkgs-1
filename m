From: "pagedmov" <pagedmov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tinyfetch: init at 0.2
Date: Sun, 10 Nov 2024 06:27:25 +0000
Message-ID: <354927.patch.cbab3526ee38@nixpkgs.nixlore.dev>
In-Reply-To: <354927@nixpkgs.nixlore.dev>
References: <354927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354927/commits/cbab3526ee3876f62e2ee4729c36c7e0800d98bb
X-GitHub-Login: km-clay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyfetch/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ti/tinyfetch/package.nix

diff --git a/pkgs/by-name/ti/tinyfetch/package.nix b/pkgs/by-name/ti/tinyfetch/package.nix
new file mode 100644
index 000000000000..728d85a7afb4
--- /dev/null
+++ b/pkgs/by-name/ti/tinyfetch/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tinyfetch";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner = "abrik1";
+    repo = "tinyfetch";
+    rev = "refs/tags/${version}";
+    hash = "sha256-I0OurcPKKZntZn7Bk9AnWdpSrU9olGp7kghdOajPDeQ=";
+  };
+
+  sourceRoot = "${src.name}/src";
+
+  buildPhase = ''
+    runHook preBuild
+    $CC tinyfetch.c -o tinyfetch
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 tinyfetch -t $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Simple fetch in C which is tiny and fast";
+    homepage = "https://github.com/abrik1/tinyfetch";
+    license = lib.licenses.mit;
+    mainProgram = "tinyfetch";
+    maintainers = with lib.maintainers; [ pagedMov ];
+    platforms = lib.platforms.unix;
+  };
+}
