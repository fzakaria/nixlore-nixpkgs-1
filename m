From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] postgresqlPackages.documentdb-ferretdb: init at 0.103.0-ferretdb-2.2.0
Date: Tue, 01 Apr 2025 16:03:05 +0000
Message-ID: <395216.patch.c747810f428d@nixpkgs.nixlore.dev>
In-Reply-To: <395216@nixpkgs.nixlore.dev>
References: <395216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395216/commits/c747810f428d759e61e091149cb1728a65fcf834
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../postgresql/ext/documentdb-ferretdb.nix    | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/documentdb-ferretdb.nix

diff --git a/pkgs/servers/sql/postgresql/ext/documentdb-ferretdb.nix b/pkgs/servers/sql/postgresql/ext/documentdb-ferretdb.nix
new file mode 100644
index 000000000000..a66e346cca70
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/documentdb-ferretdb.nix
@@ -0,0 +1,50 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  pkg-config,
+  mongoc,
+  pcre2,
+  intelrdfpmathlib,
+  openssl,
+  postgresqlBuildExtension,
+  libkrb5,
+  rum,
+}:
+postgresqlBuildExtension (finalAttrs: {
+  pname = "documentdb";
+  version = "0.103.0-ferretdb-2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ferretdb";
+    repo = "documentdb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ewbSr7MBPTxOjGsA2DrBCqmQkbJ5ioobPcH4QKzgsnI=";
+  };
+  env = {
+    NIX_CFLAGS_COMPILE = "-Wno-error";
+    NIX_CFLAGS_LINK = "-lbid";
+    BUILD_SOURCEBRANCH = finalAttrs.src.tag;
+    BUILD_SOURCEVERSION = "NixOS";
+  };
+
+  postPatch = ''
+    patchShebangs scripts
+  '';
+
+  postInstall = ''
+    ln -s ${rum}/lib/rum.so $out/lib/rum.so
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    mongoc
+    pcre2
+    intelrdfpmathlib
+    openssl
+    libkrb5
+  ];
+})
