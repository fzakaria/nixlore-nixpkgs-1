From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubetrim: init at 0.0.1
Date: Thu, 07 Nov 2024 03:27:28 +0000
Message-ID: <354130.patch.c5edbce75d1b@nixpkgs.nixlore.dev>
In-Reply-To: <354130@nixpkgs.nixlore.dev>
References: <354130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354130/commits/c5edbce75d1b6c2d8a11ea5821acb65134057c5a
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ku/kubetrim/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubetrim/package.nix

diff --git a/pkgs/by-name/ku/kubetrim/package.nix b/pkgs/by-name/ku/kubetrim/package.nix
new file mode 100644
index 000000000000..1e94339958bf
--- /dev/null
+++ b/pkgs/by-name/ku/kubetrim/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  name = "kubetrim";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "alexellis";
+    repo = "kubetrim";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-fX8CbId2ArJlnGkevCSB7eE6Ovs8vJR9+l//k4DgvK4=";
+  };
+
+  vendorHash = "sha256-m9OuVFlD4F170Q6653HdvUhdULjR2cAttLsUN03XIXo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/alexellis/kubetrim/pkg.Version=${version}"
+  ];
+
+  meta = {
+    description = "Trim your KUBECONFIG automatically";
+    homepage = "https://github.com/alexellis/kubetrim";
+    changelog = "https://github.com/alexellis/kubetrim/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bbigras ];
+    mainProgram = "kubetrim";
+  };
+}
