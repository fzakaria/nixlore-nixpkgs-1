From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mptcpd: init at 0.13
Date: Thu, 14 Nov 2024 15:40:39 +0000
Message-ID: <355928.patch.d3aff108c8c3@nixpkgs.nixlore.dev>
In-Reply-To: <355928@nixpkgs.nixlore.dev>
References: <355928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355928/commits/d3aff108c8c3d88f847347477a4fdff6801753b7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <131599+mweinelt@users.noreply.github.com>
---
 pkgs/by-name/mp/mptcpd/package.nix | 79 ++++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/mp/mptcpd/package.nix

diff --git a/pkgs/by-name/mp/mptcpd/package.nix b/pkgs/by-name/mp/mptcpd/package.nix
new file mode 100644
index 000000000000..eee2d99f7ad9
--- /dev/null
+++ b/pkgs/by-name/mp/mptcpd/package.nix
@@ -0,0 +1,79 @@
+{
+  autoreconfHook,
+  autoconf-archive,
+  doxygen,
+  ell,
+  fetchFromGitHub,
+  fontconfig,
+  graphviz,
+  lib,
+  pandoc,
+  perl,
+  pkg-config,
+  stdenv,
+  systemd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mptcpd";
+  version = "0.13";
+
+  src = fetchFromGitHub {
+    owner = "multipath-tcp";
+    repo = "mptcpd";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-gPXtYmCLJ8eL6VfCi3kpDA7lNn38WB6J4FXefdu2D7M=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    doxygen
+    graphviz
+    pandoc
+    perl
+    pkg-config
+  ];
+
+  # ref. https://github.com/multipath-tcp/mptcpd/blob/main/README.md#bootstrapping
+  preConfigure = "./bootstrap";
+
+  # fix: 'To avoid this warning please remove this line from your configuration file or upgrade it using "doxygen -u"'
+  postConfigure = "doxygen -u";
+
+  configureFlags = [
+    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+  ];
+
+  # fix: 'Fontconfig error: Cannot load default config file: No such file: (null)'
+  env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
+
+  buildInputs = [
+    ell
+    systemd
+  ];
+
+  # fix: 'Fontconfig error: No writable cache directories'
+  preBuild = "export XDG_CACHE_HOME=$(mktemp -d)";
+
+  # build and install doc
+  postBuild = "make doxygen-doc";
+  postInstall = "mv doc $doc";
+
+  doCheck = true;
+
+  meta = {
+    description = "Daemon for Linux that performs Multipath TCP path management related operations in the user space";
+    homepage = "https://github.com/multipath-tcp/mptcpd";
+    changelog = "https://github.com/multipath-tcp/mptcpd/blob/${finalAttrs.src.rev}/NEWS";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nim65s ];
+    mainProgram = "mptcpize";
+    platforms = lib.platforms.linux;
+  };
+})
