From: "kilimnik" <mail@kilimnik.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] d2vm: init at 0.2.0
Date: Mon, 10 Jun 2024 17:44:34 +0000
Message-ID: <318861.patch.bbc42f52083a@nixpkgs.nixlore.dev>
In-Reply-To: <318861@nixpkgs.nixlore.dev>
References: <318861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318861/commits/bbc42f52083a5a1d8b3181e85690b1ba2840c715
X-GitHub-Login: kilimnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d2/d2vm/package.nix | 87 ++++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/d2/d2vm/package.nix

diff --git a/pkgs/by-name/d2/d2vm/package.nix b/pkgs/by-name/d2/d2vm/package.nix
new file mode 100644
index 000000000000..ea9565f3678f
--- /dev/null
+++ b/pkgs/by-name/d2/d2vm/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  docker,
+  util-linux,
+  udev,
+  parted,
+  e2fsprogs,
+  dosfstools,
+  mount,
+  gnutar,
+  syslinux,
+  qemu-utils,
+  multipath-tools,
+  sparsecat,
+  qemu,
+  virtualbox,
+  qemuSupport ? false,
+  virtualboxSupport ? false,
+}:
+
+buildGoModule rec {
+  pname = "d2vm";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "linka-cloud";
+    repo = "d2vm";
+    rev = "v${version}";
+    hash = "sha256-cSl9WfJIbnl3WyUTQjgCukhQ91uIyGB2xFPr5VF8E/U=";
+  };
+
+  subPackages = [ "cmd/d2vm" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  vendorHash = "sha256-pzO1qCRWR6+Htv+RZT8ZI+MUYkMumODushp/iUIc114=";
+
+  preBuild = ''
+    cp ${sparsecat}/bin/sparsecat cmd/d2vm/run/sparsecat-linux-amd64
+    cp ${sparsecat}/bin/sparsecat cmd/d2vm/run/sparsecat-linux-arm64
+  '';
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  postPatch = ''
+    substituteInPlace builder.go \
+      --replace /usr/lib/syslinux/mbr/mbr.bin ${syslinux}/share/syslinux/mbr.bin
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/d2vm \
+      --suffix PATH : ${
+        lib.makeBinPath (
+          [
+            docker
+            util-linux
+            udev
+            parted
+            e2fsprogs
+            dosfstools
+            mount
+            gnutar
+            syslinux
+            qemu-utils
+            multipath-tools
+          ]
+          ++ lib.optionals qemuSupport [ qemu ]
+          ++ lib.optionals virtualboxSupport [ virtualbox ]
+        )
+      }
+  '';
+
+  meta = {
+    description = "Build Virtual Machine Image from Dockerfile or Docker image";
+    homepage = "https://github.com/linka-cloud/d2vm";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kilimnik ];
+  };
+}
