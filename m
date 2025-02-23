From: "Cameron Smith" <cameron.ray.smith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] holos: init at 0.104.1
Date: Sun, 23 Feb 2025 04:17:44 +0000
Message-ID: <384434.patch.18d1e280b53e@nixpkgs.nixlore.dev>
In-Reply-To: <384434@nixpkgs.nixlore.dev>
References: <384434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384434/commits/18d1e280b53e15754712bf1772bca6cb0cb46f0e
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Cameron Smith <cameron.ray.smith@gmail.com>
---
 pkgs/by-name/ho/holos/package.nix | 54 +++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ho/holos/package.nix

diff --git a/pkgs/by-name/ho/holos/package.nix b/pkgs/by-name/ho/holos/package.nix
new file mode 100644
index 000000000000..df879231f1b9
--- /dev/null
+++ b/pkgs/by-name/ho/holos/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  holos,
+  kubectl,
+  kustomize,
+  kubernetes-helm,
+}:
+buildGoModule rec {
+  pname = "holos";
+  version = "0.104.1";
+
+  src = fetchFromGitHub {
+    owner = "holos-run";
+    repo = "holos";
+    rev = "v${version}";
+    hash = "sha256-4LCNKPf+b7O9DHCmOzaI8clCbmikyAAG+6C3I0aQdMg=";
+  };
+
+  vendorHash = "sha256-FR3H2NS4sEYjGmzIyaUglby98AgDAgbIzl9de8h/cj8=";
+
+  ldflags = [
+    "-w"
+    "-X github.com/holos-run/holos/version.GitDescribe=v${version}"
+    "-X github.com/holos-run/holos/version.GitCommit=${src.rev}"
+    "-X github.com/holos-run/holos/version.GitTreeState=clean"
+    # fix time for deterministic builds
+    "-X github.com/holos-run/holos/version.BuildDate=1970-01-01T00:00:00Z"
+  ];
+
+  subPackages = [ "cmd/holos" ];
+
+  nativeCheckInputs = [
+    kubernetes-helm
+    kubectl
+    kustomize
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = holos;
+    command = "holos --version || true";
+    version = "${version}";
+  };
+
+  meta = with lib; {
+    description = "Holos CLI tool";
+    homepage = "https://github.com/holos-run/holos";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cameronraysmith ];
+    mainProgram = "holos";
+  };
+}
