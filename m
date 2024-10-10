From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] libxo: init at 1.7.5
Date: Thu, 10 Oct 2024 22:38:41 +0000
Message-ID: <347814.patch.8a0d88440586@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/8a0d8844058659ee01071edb4ed231e6321b882f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxo/package.nix | 70 +++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/li/libxo/package.nix

diff --git a/pkgs/by-name/li/libxo/package.nix b/pkgs/by-name/li/libxo/package.nix
new file mode 100644
index 000000000000..8e20b8edc7b1
--- /dev/null
+++ b/pkgs/by-name/li/libxo/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  autoreconfHook,
+  bash,
+  libtool,
+  fetchFromGitHub,
+  nix-update-script,
+  perl,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libxo";
+  version = "1.7.5";
+
+  src = fetchFromGitHub {
+    owner = "Juniper";
+    repo = "libxo";
+    rev = finalAttrs.version;
+    hash = "sha256-ElSxegY2ejw7IuIMznfVpl29Wyvpx9k1BdXregzYsoQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail LIBTOOL=glibtool 'LIBTOOL=${lib.getExe libtool}'
+
+    # Remove impurities
+    substituteInPlace libxo/Makefile.am \
+      --replace-fail '-L/opt/local/lib' ""
+  '';
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+    "man"
+  ];
+
+  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # libxo misdetects malloc and realloc when cross-compiling on Darwin
+    "ac_cv_func_malloc_0_nonnull=yes"
+    "ac_cv_func_realloc_0_nonnull=yes"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [
+    autoreconfHook
+    # For patchShebangs in postInstall
+    bash
+    perl
+  ];
+
+  postInstall = ''
+    moveToOutput "bin/libxo-config" "$dev"
+    patchShebangs --host "$out/bin"
+  '';
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Library to generate text, XML, JSON, and HTML";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.reckenrode ];
+    platforms = lib.platforms.unix;
+  };
+})
