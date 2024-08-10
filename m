From: "@zimeg" <zim@o526.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gensort: init at 1.5
Date: Sat, 10 Aug 2024 21:21:59 +0000
Message-ID: <333774.patch.24111b41c55b@nixpkgs.nixlore.dev>
In-Reply-To: <333774@nixpkgs.nixlore.dev>
References: <333774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333774/commits/24111b41c55bd930c45487a85a742438c631e8ac
X-GitHub-Login: zimeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Donovan Glover <donovan@dglover.co>
---
 pkgs/by-name/ge/gensort/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ge/gensort/package.nix

diff --git a/pkgs/by-name/ge/gensort/package.nix b/pkgs/by-name/ge/gensort/package.nix
new file mode 100644
index 000000000000..fb15fa009dc4
--- /dev/null
+++ b/pkgs/by-name/ge/gensort/package.nix
@@ -0,0 +1,45 @@
+{
+  fetchurl,
+  lib,
+  zlib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "gensort";
+  version = "1.5";
+
+  src = fetchurl {
+    url = "https://www.ordinal.com/try.cgi/gensort-${finalAttrs.version}.tar.gz";
+    hash = "sha256-f3VzeD2CmM7z3Uqh24IlyRTeGgz+0oOWXqILaYOKZ60=";
+  };
+
+  buildInputs = [
+    zlib
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 gensort $out/bin/gensort
+    install -Dm755 valsort $out/bin/valsort
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Generate and validate records for the sorting benchmark";
+    longDescription = ''
+      The gensort program can be used to generate input records for the sort
+      benchmarks presented on www.sortbenchmark.org.
+
+      The valsort program can be used to validate the sort output file is
+      correct.
+    '';
+    homepage = "https://www.ordinal.com/gensort.html";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ zimeg ];
+    mainProgram = "gensort";
+    platforms = lib.platforms.linux;
+  };
+})
