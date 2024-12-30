From: "Stefan Keidel" <1188614+stefankeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cyphernetes: init at 0.14.0
Date: Mon, 30 Dec 2024 14:52:24 +0000
Message-ID: <369416.patch.e7d461202446@nixpkgs.nixlore.dev>
In-Reply-To: <369416@nixpkgs.nixlore.dev>
References: <369416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369416/commits/e7d461202446c9b4ff7828afe682dce13c797fe6
X-GitHub-Login: stefankeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added cyphernetes CLI as new package. Other components might follow
---
 pkgs/by-name/cy/cyphernetes/package.nix | 34 +++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/cy/cyphernetes/package.nix

diff --git a/pkgs/by-name/cy/cyphernetes/package.nix b/pkgs/by-name/cy/cyphernetes/package.nix
new file mode 100644
index 000000000000..4fc4171cdbeb
--- /dev/null
+++ b/pkgs/by-name/cy/cyphernetes/package.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, buildGoModule, fetchFromGitHub, cyphernetes }:
+
+buildGoModule rec {
+  pname = "cyphernetes";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "AvitalTamir";
+    repo = "cyphernetes";
+    rev = "v${version}";
+    hash = "sha256-rxZWI+2eWMNTjphxS+lsxAoZUXD8wWF1pfe6hLBxtuM=";
+  };
+
+  ldflags = [
+    "-X main.Version=${version}"
+  ];
+
+  vendorHash = "sha256-DRzYgpHShZn+17R1Jj/arwAP5lyTpWelmwloUxT3n5Y=";
+  doCheck = false; # kubeconfig doesn't have a current context, ignore for now
+
+  # we build only the cli in this first iteration. webserver and other components might follow
+  subPackages = [
+    "cmd/cyphernetes"
+  ];
+
+  meta = with lib; {
+    description = "A Kubernetes Query Language ";
+    homepage = "https://github.com/AvitalTamir/cyphernetes";
+    changelog = "https://github.com/AvitalTamir/cyphernetes/releases/tag/v${version}";
+    license = licenses.asl20;
+    mainProgram = "cyphernetes";
+    maintainers = with maintainers; [ stefankeidel ];
+  };
+}
