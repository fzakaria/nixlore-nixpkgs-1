From: "George" <cococolanosugar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goctl: init at 1.8.3
Date: Thu, 15 May 2025 10:13:08 +0000
Message-ID: <407314.patch.8e7e2e274c4d@nixpkgs.nixlore.dev>
In-Reply-To: <407314@nixpkgs.nixlore.dev>
References: <407314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407314/commits/8e7e2e274c4d6ffe36af01a0f95b70f397e81d8d
X-GitHub-Login: cococolanosugar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/go/go-zero-cli/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

goctl: init at 1.8.3
---
 maintainers/maintainer-list.nix   |  6 +++++
 pkgs/by-name/go/goctl/package.nix | 42 +++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/go/goctl/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 25e657c37d32..23e9410f6ded 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4811,6 +4811,12 @@
     name = "Coca";
     keys = [ { fingerprint = "99CB 86FF 62BB 7DA4 8903  B16D 0328 2DF8 8179 AB19"; } ];
   };
+  cococolanosugar = {
+    name = "George Xu";
+    github = "cococolanosugar";
+    githubId = 1736138;
+    email = "cococolanosugar@gmail.com";
+  };
   coconnor = {
     email = "coreyoconnor@gmail.com";
     github = "coreyoconnor";
diff --git a/pkgs/by-name/go/goctl/package.nix b/pkgs/by-name/go/goctl/package.nix
new file mode 100644
index 000000000000..95c9c1befec9
--- /dev/null
+++ b/pkgs/by-name/go/goctl/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "goctl";
+  version = "1.8.3";
+
+  src = fetchFromGitHub {
+    owner = "zeromicro";
+    repo = "go-zero";
+    tag = "v${version}";
+    hash = "sha256-v5WzqMotF9C7i9hTYSjaPmTwveBVDVn+SKQXYuS4Rdc=";
+  };
+
+  vendorHash = "sha256-tOIlfYiAI9m7oTZyPDCzTXg9XTwBb6EOVLzDfZnzL4E=";
+
+  modRoot = "tools/goctl";
+  subPackages = [ "." ];
+
+  doCheck = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "CLI handcuffle of go-zero, a cloud-native Go microservices framework";
+    longDescription = ''
+      goctl is a go-zero's built-in handcuffle that is a major
+      lever to increase development efficiency, generating code,
+      document, deploying k8s yaml, dockerfile, etc.
+    '';
+    homepage = "https://go-zero.dev";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cococolanosugar ];
+    mainProgram = "goctl";
+  };
+}
