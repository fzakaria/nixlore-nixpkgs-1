From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvisor: 20240311.0-unstable-2024-03-25 -> 20240401.0
Date: Sun, 07 Apr 2024 21:17:04 +0000
Message-ID: <302429.patch.a9d1901115b4@nixpkgs.nixlore.dev>
In-Reply-To: <302429@nixpkgs.nixlore.dev>
References: <302429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302429/commits/a9d1901115b47b532a249a37f33f3141cd952ee7
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/gvisor/default.nix         | 52 -------------------
 pkgs/by-name/gv/gvisor/package.nix            | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 52 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/gvisor/default.nix
 create mode 100644 pkgs/by-name/gv/gvisor/package.nix

diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
deleted file mode 100644
index 0a1d737b2eed..000000000000
--- a/pkgs/applications/virtualization/gvisor/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, nixosTests
-, buildGoModule
-, fetchFromGitHub
-, iproute2
-, iptables
-, makeWrapper
-, procps
-}:
-
-buildGoModule {
-  pname = "gvisor";
-  version = "20240311.0-unstable-2024-03-25";
-
-  # gvisor provides a synthetic go branch (https://github.com/google/gvisor/tree/go)
-  # that can be used to build gvisor without bazel.
-  # For updates, you should stick to the commits labeled "Merge release-** (automated)"
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "gvisor";
-    rev = "b1e227737fd6e3bb3b11a403a1a5013bc89b3b60";
-    hash = "sha256-EfXzXkoEgtEerNMacRhbITCRig+t23WlIRya0BlJZcE=";
-  };
-
-  vendorHash = "sha256-jbMXeNXzvjfJcIfHjvf8I3ePjm6KFTXJ94ia4T2hUs4=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  CGO_ENABLED = 0;
-
-  ldflags = [ "-s" "-w" ];
-
-  subPackages = [ "runsc" "shim" ];
-
-  postInstall = ''
-    # Needed for the 'runsc do' subcommand
-    wrapProgram $out/bin/runsc \
-      --prefix PATH : ${lib.makeBinPath [ iproute2 iptables procps ]}
-    mv $out/bin/shim $out/bin/containerd-shim-runsc-v1
-  '';
-
-  passthru.tests = { inherit (nixosTests) gvisor; };
-
-  meta = with lib; {
-    description = "Application Kernel for Containers";
-    homepage = "https://github.com/google/gvisor";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ andrew-d gpl ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
new file mode 100644
index 000000000000..ceb122a2c08d
--- /dev/null
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, nixosTests
+, buildGoModule
+, fetchFromGitHub
+, iproute2
+, iptables
+, makeWrapper
+, procps
+}:
+
+buildGoModule {
+  pname = "gvisor";
+  version = "20240401.0";
+
+  # gvisor provides a synthetic go branch (https://github.com/google/gvisor/tree/go)
+  # that can be used to build gvisor without bazel.
+  # For updates, you should stick to the commits labeled "Merge release-** (automated)"
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "gvisor";
+    rev = "9d995324d058812a5476f8c06b20167012511e9c";
+    hash = "sha256-idgUEbYAfnm/HphVs12Sj1FwG+jmL2BBr0PJnG9BC3A=";
+  };
+
+  vendorHash = "sha256-jbMXeNXzvjfJcIfHjvf8I3ePjm6KFTXJ94ia4T2hUs4=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  CGO_ENABLED = 0;
+
+  ldflags = [ "-s" "-w" ];
+
+  subPackages = [ "runsc" "shim" ];
+
+  postInstall = ''
+    # Needed for the 'runsc do' subcommand
+    wrapProgram $out/bin/runsc \
+      --prefix PATH : ${lib.makeBinPath [ iproute2 iptables procps ]}
+    mv $out/bin/shim $out/bin/containerd-shim-runsc-v1
+  '';
+
+  passthru.tests = { inherit (nixosTests) gvisor; };
+
+  meta = with lib; {
+    description = "Application Kernel for Containers";
+    homepage = "https://github.com/google/gvisor";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ andrew-d gpl ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5fea92ed7f74..f5a2ceb9981d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31747,8 +31747,6 @@ with pkgs;
 
   gv = callPackage ../applications/misc/gv { };
 
-  gvisor = callPackage ../applications/virtualization/gvisor { };
-
   guvcview = libsForQt5.callPackage ../os-specific/linux/guvcview { };
 
   gwc = callPackage ../applications/audio/gwc { };
