From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/35] terraform-docs: move to by-name
Date: Thu, 25 Jul 2024 20:39:52 +0000
Message-ID: <329997.patch.e6717ef35b7b@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/e6717ef35b7bf4d67865a388c60b28b642a3853b
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/terraform-docs/default.nix        | 26 -------------------
 pkgs/by-name/te/terraform-docs/package.nix    | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 26 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/terraform-docs/default.nix
 create mode 100644 pkgs/by-name/te/terraform-docs/package.nix

diff --git a/pkgs/applications/networking/cluster/terraform-docs/default.nix b/pkgs/applications/networking/cluster/terraform-docs/default.nix
deleted file mode 100644
index df4457de8e54..000000000000
--- a/pkgs/applications/networking/cluster/terraform-docs/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-buildGoModule rec {
-  pname = "terraform-docs";
-  version = "0.18.0";
-
-  src = fetchFromGitHub {
-    owner = "terraform-docs";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-XZS+mGp2QsrKS3fPZd0ja4w/CAfPcyzSgwolQ+StER0=";
-  };
-
-  vendorHash = "sha256-aweKTHQBYYqSp8CymwhnVv1WNQ7cZ1/bJNz7DSo7PKc=";
-
-  meta = with lib; {
-    description = "Utility to generate documentation from Terraform modules in various output formats";
-    mainProgram = "terraform-docs";
-    homepage = "https://github.com/terraform-docs/terraform-docs/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ zimbatm ];
-  };
-}
diff --git a/pkgs/by-name/te/terraform-docs/package.nix b/pkgs/by-name/te/terraform-docs/package.nix
new file mode 100644
index 000000000000..df4457de8e54
--- /dev/null
+++ b/pkgs/by-name/te/terraform-docs/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "terraform-docs";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "terraform-docs";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-XZS+mGp2QsrKS3fPZd0ja4w/CAfPcyzSgwolQ+StER0=";
+  };
+
+  vendorHash = "sha256-aweKTHQBYYqSp8CymwhnVv1WNQ7cZ1/bJNz7DSo7PKc=";
+
+  meta = with lib; {
+    description = "Utility to generate documentation from Terraform modules in various output formats";
+    mainProgram = "terraform-docs";
+    homepage = "https://github.com/terraform-docs/terraform-docs/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zimbatm ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5af21cfed20b..afe943669609 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39464,8 +39464,6 @@ with pkgs;
 
   terraform-backend-git = callPackage ../applications/networking/cluster/terraform-backend-git { };
 
-  terraform-docs = callPackage ../applications/networking/cluster/terraform-docs { };
-
   terraform-inventory = callPackage ../applications/networking/cluster/terraform-inventory { };
 
   terraform-landscape = callPackage ../applications/networking/cluster/terraform-landscape { };
