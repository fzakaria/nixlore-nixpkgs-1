From: "Sanskarzz" <sanskar.gur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] kyverno-chainsaw: init at 0.1.6
Date: Tue, 27 Feb 2024 17:36:14 +0000
Message-ID: <291892.patch.808b08f96f54@nixpkgs.nixlore.dev>
In-Reply-To: <291892@nixpkgs.nixlore.dev>
References: <291892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291892/commits/808b08f96f547d897d63d4484102544367338d24
X-GitHub-Login: Sanskarzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sanskarzz <sanskar.gur@gmail.com>
---
 .../cluster/kyverno-chainsaw/default.nix      | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix

diff --git a/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix b/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
new file mode 100644
index 000000000000..a89a7aad21e9
--- /dev/null
+++ b/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "kyverno-chainsaw";
+  version = "0.1.6";
+  cli = "chainsaw";
+
+  src = fetchFromGitHub {
+    owner = "kyverno";
+    repo = "chainsaw";
+    rev = "v${version}";
+    sha256 = "sha256-14swkcv70qn1ka0pb3za9a4r15shm1aw93by2k3b1kx3qdar1bcs";
+  };
+
+  vendorHash = "sha256-466ad9e33cfd22ba799db99b21ab23d4";
+
+  ldflags = [
+    "-s" "-w"
+    "-X github.com/kyverno/chainsaw/pkg/version.BuildVersion=v${version}"
+    "-X github.com/kyverno/chainsaw/pkg/version.BuildHash=${version}"
+    "-X github.com/kyverno/chainsaw/pkg/version.BuildTime=1970-01-01_00:00:00"
+  ];
+
+  meta = with lib; {
+    description = "Chainsaw is a tool developed to run end to end tests in Kubernetes clusters.";
+    homepage = "https://github.com/kyverno/chainsaw";
+    changelog = "https://github.com/kyverno/chainsaw/releases/tag/v${version}";
+    license = licenses.asl20;
+    mainProgram = "chainsaw";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26533c85ad7a..470ff0a1d40c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9860,6 +9860,8 @@ with pkgs;
 
   kyverno = callPackage ../applications/networking/cluster/kyverno { };
 
+  kyverno-chainsaw = callPackage ../application/networking/cluster/kyverno-chainsaw { };
+
   k6 = callPackage ../development/tools/k6 { };
 
   l2md = callPackage ../tools/text/l2md { };
