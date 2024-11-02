From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] asmc: init at 2.36.02
Date: Sat, 02 Nov 2024 16:02:21 +0000
Message-ID: <353157.patch.4b6a0f744493@nixpkgs.nixlore.dev>
In-Reply-To: <353157@nixpkgs.nixlore.dev>
References: <353157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353157/commits/4b6a0f744493bef9798a6b65ae7baf689a6f7c8b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmc/package.nix | 61 ++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/as/asmc/package.nix

diff --git a/pkgs/by-name/as/asmc/package.nix b/pkgs/by-name/as/asmc/package.nix
new file mode 100644
index 000000000000..b5e05f1879cb
--- /dev/null
+++ b/pkgs/by-name/as/asmc/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "asmc";
+  version = "2.36.02-unstable-2024-11-01";
+
+  src = fetchFromGitHub {
+    owner = "nidud";
+    repo = "asmc";
+    rev = "7dda9a180031c3723e270e0b6f51f4d8b73004a9";
+    hash = "sha256-Uk9K8m8r9stetIlUoVfBlayeDZSDvt1EmTI68W8dwso=";
+  };
+
+  makeFlags = [
+    "-C"
+    "source/asmc"
+    # Fails to build with the PIE default, sadly.
+    "pic-default=no"
+  ];
+
+  hardeningDisable = [ "pie" ];
+
+  # Lots of undeclared dependencies.
+  enableParallelBuilding = false;
+
+  postPatch = ''
+    # Unconditionally passes `-Wl,-pie` even when PIC is disabled, and
+    # then fails to build with it.
+    substituteInPlace source/asmc/makefile \
+      --replace-fail 'gcc -Wl,-pie' gcc
+  '';
+
+  # `make install` hard‐codes `/usr` and `sudo`; not worth it.
+  #
+  # This doesn’t handle the include or library directories because we
+  # just use this for `_7zz` and don’t install any of the libraries.
+  # Better to fail fast if anyone needs them so they know they’ll need
+  # to adjust this derivation.
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp source/asmc/{asmc,asmc64} $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "MASM‐compatible assembler";
+    homepage = "https://github.com/nidud/asmc";
+    changelog = "https://github.com/nidud/asmc/blob/${finalAttrs.src.rev}/source/asmc/history.txt";
+    license = lib.licenses.gpl2Only;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    maintainers = [ lib.maintainers.jk ];
+    platforms = lib.systems.inspect.patternLogicalAnd lib.systems.inspect.patterns.isx86 lib.systems.inspect.patterns.isLinux;
+  };
+})
