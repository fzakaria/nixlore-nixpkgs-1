From: "Pierre-Etienne Meunier" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-ofi-nccl: new package at 1.13.2
Date: Wed, 15 Jan 2025 15:42:57 +0000
Message-ID: <374089.patch.3f808a879ce9@nixpkgs.nixlore.dev>
In-Reply-To: <374089@nixpkgs.nixlore.dev>
References: <374089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374089/commits/3f808a879ce990c5f380b2efae5d94caf4035dc7
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-ofi-nccl/package.nix | 48 ++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/aw/aws-ofi-nccl/package.nix

diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
new file mode 100644
index 000000000000..2ef7145e703d
--- /dev/null
+++ b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  automake,
+  autoconf,
+  libtool,
+  cudaPackages,
+  libfabric,
+  hwloc,
+}:
+
+stdenv.mkDerivation {
+  name = "aws-ofi-nccl";
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "aws-ofi-nccl";
+    rev = "v1.13.2-aws";
+    hash = "sha256-nOoGVNut17GbAIasRxRo1qsJQiSYwWWSmQFjAC756hw=";
+  };
+  nativeBuildInputs = [
+    automake
+    autoconf
+    libtool
+  ];
+
+  propagatedBuildInputs = [
+    cudaPackages.nccl
+    cudaPackages.cuda_cudart
+    libfabric
+    hwloc
+  ];
+
+  preConfigure = "./autogen.sh";
+
+  meta = with lib; {
+    description = "";
+    longDescription = ''
+      AWS OFI NCCL is a plug-in which enables EC2 developers to use
+      libfabric as a network provider while running NVIDIA's NCCL
+      based applications.
+    '';
+    homepage = "https://github.com/aws/aws-ofi-nccl";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ sielicki ];
+    platforms = cudaPackages.nccl.meta.platforms;
+  };
+}
