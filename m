From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nolibc: init
Date: Sun, 27 Apr 2025 17:07:49 +0000
Message-ID: <402322.patch.14e8d8782e84@nixpkgs.nixlore.dev>
In-Reply-To: <402322@nixpkgs.nixlore.dev>
References: <402322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402322/commits/14e8d8782e842e0074b50380c02535e0044d64ed
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nolibc/package.nix | 66 ++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/no/nolibc/package.nix

diff --git a/pkgs/by-name/no/nolibc/package.nix b/pkgs/by-name/no/nolibc/package.nix
new file mode 100644
index 000000000000..bd22bcb99ba9
--- /dev/null
+++ b/pkgs/by-name/no/nolibc/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenvNoLibc,
+  linuxHeaders,
+}:
+
+stdenvNoLibc.mkDerivation (finalAttrs: {
+  pname = "nolibc";
+
+  inherit (linuxHeaders) version src;
+
+  # Nolibc depends on these headers
+  propagatedBuildInputs = [ linuxHeaders ];
+
+  setSourceRoot = ''
+    sourceRoot=$(echo */tools/include/nolibc)
+  '';
+
+  makeFlags = [ "ARCH=${stdenvNoLibc.hostPlatform.linuxArch}" ];
+  makeTarget = [ "headers" ];
+
+  # The Makefile insists on installing to $(OUTPUT)/sysroot, so we satisfy
+  # their wish, use the default of current directory, and copy in installPhase.
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    cp -r -t "$out" sysroot/*
+    runHook postInstall
+  '';
+
+  # {check,installCheck}Phase are disabled if cross, so we use our own phase
+  postPhases = [ "nolibcCheckPhase" ];
+
+  # For nolibcCheckPhase
+  hardeningDisable = [
+    "stackprotector" # Segfaults due to no TLS support
+  ];
+
+  nolibcCheckPhase =
+    ''
+      echo "Doing a compilation test"
+
+      cat > hello-world.c <<END
+      #include <stdio.h>
+
+      int main() { puts("Hello, world!"); }
+      END
+
+      $CC -Os -o hello-world \
+        -nostdlib -nostdinc -static -I "$out/include" \
+        hello-world.c \
+        ${lib.optionalString stdenvNoLibc.cc.isGNU "-lgcc"}
+    ''
+    + lib.optionalString (stdenvNoLibc.buildPlatform.canExecute stdenvNoLibc.hostPlatform) ''
+      echo "Doing a running test"
+      ./hello-world
+    '';
+
+  meta = {
+    description = "Libc alternative for minimal programs with very limited requirements";
+    homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/nolibc/linux-nolibc.git";
+    license = lib.licenses.mit; # Actually LGPL-2.1 OR MIT
+    maintainers = with lib.maintainers; [ dramforever ];
+    platforms = lib.platforms.linux;
+  };
+})
