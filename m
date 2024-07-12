From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-sso-cli: move to by-name
Date: Fri, 12 Jul 2024 14:35:59 +0000
Message-ID: <326572.patch.f8ef17711d71@nixpkgs.nixlore.dev>
In-Reply-To: <326572@nixpkgs.nixlore.dev>
References: <326572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326572/commits/f8ef17711d7122b0ad66689af28e286f3f2677a1
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-sso-cli/package.nix  | 46 ++++++++++++++++++++++++
 pkgs/tools/admin/aws-sso-cli/default.nix | 46 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/aw/aws-sso-cli/package.nix
 delete mode 100644 pkgs/tools/admin/aws-sso-cli/default.nix

diff --git a/pkgs/by-name/aw/aws-sso-cli/package.nix b/pkgs/by-name/aw/aws-sso-cli/package.nix
new file mode 100644
index 000000000000..9866bffb07dc
--- /dev/null
+++ b/pkgs/by-name/aw/aws-sso-cli/package.nix
@@ -0,0 +1,46 @@
+{ buildGoModule
+, fetchFromGitHub
+, getent
+, lib
+, makeWrapper
+, stdenv
+, xdg-utils
+}:
+buildGoModule rec {
+  pname = "aws-sso-cli";
+  version = "1.17.0";
+
+  src = fetchFromGitHub {
+    owner = "synfinatic";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-VEI+vCNeNoFOE+2j/OUjRszXsUQP2E1iUdPUW9X3tHk=";
+  };
+  vendorHash = "sha256-a57RtK8PxwaRrSA6W6R//GacZ+pK8mBi4ZASS5NvShE=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  ldflags = [
+    "-X main.Version=${version}"
+    "-X main.Tag=nixpkgs"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/aws-sso \
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+  '';
+
+  nativeCheckInputs = [ getent ];
+
+  checkFlags = [
+    "-skip=TestAWSConsoleUrl|TestAWSFederatedUrl"
+  ] ++ lib.optionals stdenv.isDarwin [ "--skip=TestDetectShellBash" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/synfinatic/aws-sso-cli";
+    description = "AWS SSO CLI is a secure replacement for using the aws configure sso wizard";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ devusb ];
+    mainProgram = "aws-sso";
+  };
+}
diff --git a/pkgs/tools/admin/aws-sso-cli/default.nix b/pkgs/tools/admin/aws-sso-cli/default.nix
deleted file mode 100644
index 9866bffb07dc..000000000000
--- a/pkgs/tools/admin/aws-sso-cli/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ buildGoModule
-, fetchFromGitHub
-, getent
-, lib
-, makeWrapper
-, stdenv
-, xdg-utils
-}:
-buildGoModule rec {
-  pname = "aws-sso-cli";
-  version = "1.17.0";
-
-  src = fetchFromGitHub {
-    owner = "synfinatic";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-VEI+vCNeNoFOE+2j/OUjRszXsUQP2E1iUdPUW9X3tHk=";
-  };
-  vendorHash = "sha256-a57RtK8PxwaRrSA6W6R//GacZ+pK8mBi4ZASS5NvShE=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  ldflags = [
-    "-X main.Version=${version}"
-    "-X main.Tag=nixpkgs"
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/aws-sso \
-      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
-  '';
-
-  nativeCheckInputs = [ getent ];
-
-  checkFlags = [
-    "-skip=TestAWSConsoleUrl|TestAWSFederatedUrl"
-  ] ++ lib.optionals stdenv.isDarwin [ "--skip=TestDetectShellBash" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/synfinatic/aws-sso-cli";
-    description = "AWS SSO CLI is a secure replacement for using the aws configure sso wizard";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ devusb ];
-    mainProgram = "aws-sso";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d48e0156367b..bb9a0ab07046 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3302,8 +3302,6 @@ with pkgs;
 
   aws-sam-cli = callPackage ../development/tools/aws-sam-cli { };
 
-  aws-sso-cli = callPackage ../tools/admin/aws-sso-cli { };
-
   aws-sso-creds = callPackage ../tools/admin/aws-sso-creds { };
 
   aws-vault = callPackage ../tools/admin/aws-vault { };
