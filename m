From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-fzf: init at 0.25.0
Date: Tue, 05 Nov 2024 18:01:47 +0000
Message-ID: <353879.patch.801551c91747@nixpkgs.nixlore.dev>
In-Reply-To: <353879@nixpkgs.nixlore.dev>
References: <353879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353879/commits/801551c91747e725d9e9186919a4f475fa1bfca2
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/by-name/jj/jj-fzf/package.nix | 56 ++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/jj/jj-fzf/package.nix

diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
new file mode 100644
index 000000000000..a6b11d075ab4
--- /dev/null
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  bashInteractive,
+  coreutils,
+  fetchFromGitHub,
+  fzf,
+  gawk,
+  gnused,
+  jujutsu,
+  makeWrapper,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "jj-fzf";
+  version = "0.25.0";
+
+  src = fetchFromGitHub {
+    owner = "tim-janik";
+    repo = "jj-fzf";
+    tag = "v${version}";
+    hash = "sha256-StF0TKXTgtglFDbNTAU1c7Vw+6m70Mz2RvFon3difsk=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -D jj-fzf $out/bin/jj-fzf
+    substituteInPlace $out/bin/jj-fzf \
+      --replace-fail "/usr/bin/env bash" "${lib.getExe bashInteractive}"
+    wrapProgram $out/bin/jj-fzf \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bashInteractive
+          coreutils
+          fzf
+          gawk
+          gnused
+          jujutsu
+        ]
+      }
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Text UI for Jujutsu based on fzf";
+    homepage = "https://github.com/tim-janik/jj-fzf";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ bbigras ];
+    platforms = platforms.all;
+  };
+}
