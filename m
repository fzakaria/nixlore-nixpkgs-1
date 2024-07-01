From: "steve-chavez" <stevechavezast@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] STC: init at 4.2
Date: Mon, 01 Jul 2024 00:55:40 +0000
Message-ID: <323686.patch.882031e265e2@nixpkgs.nixlore.dev>
In-Reply-To: <323686@nixpkgs.nixlore.dev>
References: <323686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323686/commits/882031e265e22b579d25a3be1981d8edd604a3f5
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

STC is a header-only library for C99. It provides Smart Template Containers.

See https://github.com/stclib/STC.

This package adds a `.pc` file so STC can be used with `pkg-config`.

```
pkg-config --cflags stc
```
---
 pkgs/by-name/st/STC/package.nix | 70 +++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/st/STC/package.nix

diff --git a/pkgs/by-name/st/STC/package.nix b/pkgs/by-name/st/STC/package.nix
new file mode 100644
index 000000000000..75947ff07d36
--- /dev/null
+++ b/pkgs/by-name/st/STC/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  writeText,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stc";
+  version = "4.2";
+
+  src = fetchFromGitHub {
+    owner = "stclib";
+    repo = "STC";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-vbFv1jPVeMQC58fVjoNlbB5w3EM/v4NGKqx0XvaJuns=";
+  };
+
+  dontBuild = true;
+
+  dontFixup = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  installPhase =
+    let
+      pc = rec {
+        name = "${finalAttrs.pname}.pc";
+        file = writeText name ''
+          includedir=@PREFIX@/include
+
+          Name: ${finalAttrs.pname}
+          Description: Smart Template Containers
+          URL: https://github.com/stclib/STC
+          Version: ${finalAttrs.version}
+          Cflags: -I''${includedir}
+        '';
+      };
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p $out
+      mkdir -p $dev/lib/pkgconfig
+
+      cp -rf $src/include $out
+
+      cp ${pc.file} $dev/lib/pkgconfig/${pc.name}
+
+      substituteInPlace $dev/lib/pkgconfig/${pc.name} \
+          --replace-fail '@PREFIX@' $out
+
+      runHook postInstall
+    '';
+
+  meta = {
+    description = "Smart Template Containers";
+    longDescription = ''
+      A modern, user friendly, generic, type-safe and fast C99 container library:
+      String, Vector, Sorted and Unordered Map and Set, Deque, Forward List, Smart Pointers, Bitset and Random numbers.
+    '';
+    homepage = "https://github.com/stclib/STC";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ steve-chavez ];
+    platforms = lib.platforms.unix;
+  };
+})
