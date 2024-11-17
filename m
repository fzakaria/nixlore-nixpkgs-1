From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knock: init at 0.8
Date: Sun, 17 Nov 2024 15:58:50 +0000
Message-ID: <356740.patch.bed6f9f48317@nixpkgs.nixlore.dev>
In-Reply-To: <356740@nixpkgs.nixlore.dev>
References: <356740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356740/commits/bed6f9f48317eec0de543629538443964b699cd4
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knock/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/kn/knock/package.nix

diff --git a/pkgs/by-name/kn/knock/package.nix b/pkgs/by-name/kn/knock/package.nix
new file mode 100644
index 000000000000..ff8582cdd828
--- /dev/null
+++ b/pkgs/by-name/kn/knock/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libpcap,
+  autoreconfHook,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "knock";
+  version = "0.8";
+
+  src = fetchFromGitHub {
+    owner = "jvinet";
+    repo = "knock";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-GOg6wovyr6J5qHm5EsOxrposFtwwx/FyJs7g0dagFmk=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libpcap
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile.am \
+      --replace-fail "sbin_PROGRAMS = knockd" "bin_PROGRAMS += knockd" \
+      --replace-fail "dist_sbin_SCRIPTS = src/knock_helper_ipt.sh" "" \
+      --replace-fail "sysconf_DATA = knockd.conf" "" \
+      --replace-fail "dist_doc_DATA = README.md TODO ChangeLog COPYING" "" \
+      --replace-fail "src/knock_helper_ipt.sh" ""
+  '';
+
+  meta = {
+    description = "A port-knocking implementation";
+    homepage = "https://github.com/jvinet/knock";
+    changelog = "https://github.com/jvinet/knock/releases";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ theobori ];
+    mainProgram = "knock";
+    platforms = lib.platforms.unix;
+  };
+})
