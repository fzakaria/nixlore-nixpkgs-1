From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-mig-parted: init at 0.12.1
Date: Fri, 11 Jul 2025 14:27:57 +0000
Message-ID: <424331.patch.09fb7969e39e@nixpkgs.nixlore.dev>
In-Reply-To: <424331@nixpkgs.nixlore.dev>
References: <424331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424331/commits/09fb7969e39ec1713ef2ac356ef7e37f3c894a40
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvidia-mig-parted/package.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvidia-mig-parted/package.nix

diff --git a/pkgs/by-name/nv/nvidia-mig-parted/package.nix b/pkgs/by-name/nv/nvidia-mig-parted/package.nix
new file mode 100644
index 000000000000..e38258d5cd95
--- /dev/null
+++ b/pkgs/by-name/nv/nvidia-mig-parted/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "nvidia-mig-parted";
+  version = "0.12.1";
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "mig-parted";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mNzwD8DaWJ0L1y2q/3UhKf0zjKRp3+XwhtFF+Stl/A0=";
+  };
+
+  vendorHash = null;
+
+  excludedPackages = [
+    "cmd/nvidia-mig-manager"
+    "deployments/devel"
+  ];
+
+  # Avoid undefined symbol: nvmlGpuInstanceGetComputeInstanceProfileInfoV
+  ldflags = [ "-extldflags=-Wl,-z,lazy" ];
+
+  meta = {
+    description = "MIG Partition Editor for NVIDIA GPUs";
+    homepage = "https://github.com/nvidia/mig-parted";
+    changelog = "https://github.com/NVIDIA/mig-parted/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jherland ];
+    mainProgram = "nvidia-mig-parted";
+  };
+})
