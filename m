From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kubectl-gadget: move to by-name
Date: Mon, 02 Sep 2024 17:27:30 +0000
Message-ID: <339064.patch.c7188fe301c7@nixpkgs.nixlore.dev>
In-Reply-To: <339064@nixpkgs.nixlore.dev>
References: <339064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339064/commits/c7188fe301c79ba920869f27570e8bd77a17aefb
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/kubectl-gadget/default.nix        | 38 -------------------
 pkgs/by-name/ku/kubectl-gadget/package.nix    | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 38 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/kubectl-gadget/default.nix
 create mode 100644 pkgs/by-name/ku/kubectl-gadget/package.nix

diff --git a/pkgs/applications/networking/cluster/kubectl-gadget/default.nix b/pkgs/applications/networking/cluster/kubectl-gadget/default.nix
deleted file mode 100644
index 30e835ba2c0b..000000000000
--- a/pkgs/applications/networking/cluster/kubectl-gadget/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "kubectl-gadget";
-  version = "0.31.0";
-
-  src = fetchFromGitHub {
-    owner = "inspektor-gadget";
-    repo = "inspektor-gadget";
-    rev = "v${version}";
-    hash = "sha256-f93PdSA3OGiUUXSQn0aUP3o5xfvjiq/3L3Bz9k4OigI=";
-  };
-
-  vendorHash = "sha256-lBfz0tzCWKEAAmpvjB2kUJ3aLjlzAjniIu/1aNE80Xg=";
-
-  CGO_ENABLED = 0;
-
-  ldflags = [
-    "-s" "-w"
-    "-X github.com/inspektor-gadget/inspektor-gadget/internal/version.version=v${version}"
-    "-X main.gadgetimage=ghcr.io/inspektor-gadget/inspektor-gadget:v${version}"
-    "-extldflags=-static"
-  ];
-
-  tags = [
-    "withoutebpf"
-  ];
-
-  subPackages = [ "cmd/kubectl-gadget" ];
-
-  meta = with lib; {
-    description = "Collection of gadgets for troubleshooting Kubernetes applications using eBPF";
-    mainProgram = "kubectl-gadget";
-    homepage = "https://inspektor-gadget.io";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ kranurag7 devusb ];
-  };
-}
diff --git a/pkgs/by-name/ku/kubectl-gadget/package.nix b/pkgs/by-name/ku/kubectl-gadget/package.nix
new file mode 100644
index 000000000000..30e835ba2c0b
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-gadget/package.nix
@@ -0,0 +1,38 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "kubectl-gadget";
+  version = "0.31.0";
+
+  src = fetchFromGitHub {
+    owner = "inspektor-gadget";
+    repo = "inspektor-gadget";
+    rev = "v${version}";
+    hash = "sha256-f93PdSA3OGiUUXSQn0aUP3o5xfvjiq/3L3Bz9k4OigI=";
+  };
+
+  vendorHash = "sha256-lBfz0tzCWKEAAmpvjB2kUJ3aLjlzAjniIu/1aNE80Xg=";
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s" "-w"
+    "-X github.com/inspektor-gadget/inspektor-gadget/internal/version.version=v${version}"
+    "-X main.gadgetimage=ghcr.io/inspektor-gadget/inspektor-gadget:v${version}"
+    "-extldflags=-static"
+  ];
+
+  tags = [
+    "withoutebpf"
+  ];
+
+  subPackages = [ "cmd/kubectl-gadget" ];
+
+  meta = with lib; {
+    description = "Collection of gadgets for troubleshooting Kubernetes applications using eBPF";
+    mainProgram = "kubectl-gadget";
+    homepage = "https://inspektor-gadget.io";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ kranurag7 devusb ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d4e6490162f4..27890bbffb36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31259,8 +31259,6 @@ with pkgs;
 
   kubectl-explore = callPackage ../applications/networking/cluster/kubectl-explore { };
 
-  kubectl-gadget = callPackage ../applications/networking/cluster/kubectl-gadget { };
-
   kubectl-images = callPackage ../applications/networking/cluster/kubectl-images { };
 
   kubectl-klock = callPackage ../applications/networking/cluster/kubectl-klock { };
