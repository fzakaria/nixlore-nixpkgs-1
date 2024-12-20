From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nvidia-modprobe: init at 550.54.14
Date: Fri, 20 Dec 2024 15:49:55 +0000
Message-ID: <366855.patch.275c9944f177@nixpkgs.nixlore.dev>
In-Reply-To: <366855@nixpkgs.nixlore.dev>
References: <366855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366855/commits/275c9944f177062a0f2f135e129c2a9140948bea
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvidia-modprobe/package.nix | 30 +++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvidia-modprobe/package.nix

diff --git a/pkgs/by-name/nv/nvidia-modprobe/package.nix b/pkgs/by-name/nv/nvidia-modprobe/package.nix
new file mode 100644
index 000000000000..effb0577338b
--- /dev/null
+++ b/pkgs/by-name/nv/nvidia-modprobe/package.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gnum4,
+}:
+stdenv.mkDerivation rec {
+  pname = "nvidia-modprobe";
+  version = "550.54.14";
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "nvidia-modprobe";
+    rev = version;
+    hash = "sha256-iBRMkvOXacs/llTtvc/ZC5i/q9gc8lMuUHxMbu8A+Kg=";
+  };
+
+  nativeBuildInputs = [ gnum4 ];
+
+  postPatch = ''
+    substituteInPlace utils.mk --replace-fail "/usr/local" "$out"
+  '';
+
+  meta = {
+    description = "Load the NVIDIA kernel module and create NVIDIA character device files ";
+    homepage = "https://github.com/NVIDIA/nvidia-modprobe";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+  };
+}
