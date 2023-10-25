From: =?utf-8?q?Andreas_St=C3=BChrk?= <andy@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumiPackages.pulumi-github, python311Packages.pulumi-github: init at 5.21.0
Date: Wed, 25 Oct 2023 19:40:38 +0000
Message-ID: <263410.patch.99d96805a220@nixpkgs.nixlore.dev>
In-Reply-To: <263410@nixpkgs.nixlore.dev>
References: <263410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263410/commits/99d96805a220c649e14e0b30e97531f78183681a
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi-packages/default.nix  |  1 +
 .../admin/pulumi-packages/pulumi-github.nix   | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/admin/pulumi-packages/pulumi-github.nix

diff --git a/pkgs/tools/admin/pulumi-packages/default.nix b/pkgs/tools/admin/pulumi-packages/default.nix
index 5aed6b171783..e4a159379309 100644
--- a/pkgs/tools/admin/pulumi-packages/default.nix
+++ b/pkgs/tools/admin/pulumi-packages/default.nix
@@ -7,6 +7,7 @@ in
   pulumi-aws-native = callPackage' ./pulumi-aws-native.nix { };
   pulumi-azure-native = callPackage' ./pulumi-azure-native.nix { };
   pulumi-command = callPackage' ./pulumi-command.nix { };
+  pulumi-github = callPackage' ./pulumi-github.nix { };
   pulumi-language-go = callPackage ./pulumi-language-go.nix { };
   pulumi-language-nodejs = callPackage ./pulumi-language-nodejs.nix { };
   pulumi-language-python = callPackage ./pulumi-language-python.nix { };
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-github.nix b/pkgs/tools/admin/pulumi-packages/pulumi-github.nix
new file mode 100644
index 000000000000..027089f4df84
--- /dev/null
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-github.nix
@@ -0,0 +1,25 @@
+{ lib
+, mkPulumiPackage
+}:
+mkPulumiPackage rec {
+  owner = "pulumi";
+  repo = "pulumi-github";
+  version = "5.21.0";
+  rev = "v${version}";
+  hash = "sha256-ZgGyr0bBupcI5Q9Ih4NYhE1axLaTgFiQ+cCZ9lIc0/w=";
+  vendorHash = "sha256-GfLhfgyVJPwjpjvF9mirxhlnjY0QyxSl/AM6dYgu/HA";
+  cmdGen = "pulumi-tfgen-github";
+  cmdRes = "pulumi-resource-github";
+  extraLdflags = [
+    "-X github.com/pulumi/${repo}/provider/v5/pkg/version.Version=v${version}"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = with lib; {
+    description = "A Pulumi package to facilitate interacting with GitHub";
+    homepage = "https://github.com/pulumi/pulumi-github";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ trundle veehaitch ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 774ffab03a2f..856fea373dd6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1265,6 +1265,8 @@ self: super: with self; {
 
   pulumi-command = pkgs.pulumiPackages.pulumi-command.sdks.python;
 
+  pulumi-github = pkgs.pulumiPackages.pulumi-github.sdks.python;
+
   pulumi-random = pkgs.pulumiPackages.pulumi-random.sdks.python;
 
   backcall = callPackage ../development/python-modules/backcall { };
