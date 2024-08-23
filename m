From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wal-listener: init at 2.6.1
Date: Fri, 23 Aug 2024 16:35:59 +0000
Message-ID: <336815.patch.faca03214205@nixpkgs.nixlore.dev>
In-Reply-To: <336815@nixpkgs.nixlore.dev>
References: <336815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336815/commits/faca03214205b5a489f2c670bcab1e373a043a66
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/wa/wal-listener/package.nix | 29 ++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/wa/wal-listener/package.nix

diff --git a/pkgs/by-name/wa/wal-listener/package.nix b/pkgs/by-name/wa/wal-listener/package.nix
new file mode 100644
index 000000000000..8768d6eccab2
--- /dev/null
+++ b/pkgs/by-name/wa/wal-listener/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+buildGoModule rec {
+  pname = "wal-listener";
+  version = "2.6.1";
+
+  src = fetchFromGitHub {
+    owner = "ihippik";
+    repo = "wal-listener";
+    rev = "v${version}";
+    hash = "sha256-OqjCFIdU4wCiPGIMrlp+nGVr0XTNHTE8zB8/toZtM44=";
+  };
+
+  vendorHash = "sha256-VUuEVH3IUuvThIt/HJx8OE8oqbjnSeqDIQxP0sl0FJw=";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "PostgreSQL WAL listener";
+    homepage = "https://github.com/ihippik/wal-listener";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bbigras ];
+  };
+}
