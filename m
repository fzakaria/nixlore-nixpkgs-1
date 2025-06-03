From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] l2tpns: init at 2.4.1
Date: Tue, 03 Jun 2025 16:23:42 +0000
Message-ID: <413644.patch.326e8b9c8f23@nixpkgs.nixlore.dev>
In-Reply-To: <413644@nixpkgs.nixlore.dev>
References: <413644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413644/commits/326e8b9c8f23e5defc98b59519988416f65a8e2e
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/l2/l2tpns/package.nix | 56 ++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/l2/l2tpns/package.nix

diff --git a/pkgs/by-name/l2/l2tpns/package.nix b/pkgs/by-name/l2/l2tpns/package.nix
new file mode 100644
index 000000000000..3d8198f51055
--- /dev/null
+++ b/pkgs/by-name/l2/l2tpns/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  libcli,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "l2tpns";
+  version = "2.4.1";
+
+  src = fetchgit {
+    url = "https://code.ffdn.org/l2tpns/l2tpns";
+    tag = finalAttrs.version;
+    hash = "sha256-nUC/pReZaEMdLIp74cRV9wq48ZObNLawcFS8hpi5E6A=";
+  };
+
+  buildInputs = [
+    libcli
+  ];
+
+  makeFlags = [
+    "INSTALL=install"
+    "DESTDIR=$(out)"
+    "bindir=/bin"
+    "libdir=$(out)/lib"
+    "etcdir=/etc/l2tpns"
+    "needrestartdir=/etc/needrestart"
+    "man5dir=/share/man/man5"
+    "man8dir=/share/man/man8"
+  ];
+
+  preInstall = ''
+    mkdir -p $out/bin
+    mkdir -p $out/$out/lib
+    mkdir -p $out/etc/l2tpns
+    mkdir -p $out/etc/needrestart
+    mkdir -p $out/share/man/man5
+    mkdir -p $out/share/man/man8
+  '';
+
+  postInstall = ''
+    mv $out/$out/lib $out/lib
+    rm -r $out/nix
+    rm -r $out/etc
+  '';
+
+  meta = {
+    description = "Layer 2 tunneling protocol network server (LNS)";
+    homepage = "https://code.ffdn.org/l2tpns/l2tpns";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ netali ];
+    mainProgram = "l2tpns";
+    platforms = lib.platforms.all;
+  };
+})
