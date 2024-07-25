From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/35] aws-vault: move to by-name
Date: Thu, 25 Jul 2024 20:40:05 +0000
Message-ID: <329997.patch.f3edb08a2880@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/f3edb08a2880a070401df9f9285ec03de6f4f1a7
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-vault/package.nix  | 58 ++++++++++++++++++++++++++
 pkgs/tools/admin/aws-vault/default.nix | 58 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 58 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/aw/aws-vault/package.nix
 delete mode 100644 pkgs/tools/admin/aws-vault/default.nix

diff --git a/pkgs/by-name/aw/aws-vault/package.nix b/pkgs/by-name/aw/aws-vault/package.nix
new file mode 100644
index 000000000000..20d0667b70e2
--- /dev/null
+++ b/pkgs/by-name/aw/aws-vault/package.nix
@@ -0,0 +1,58 @@
+{ buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, lib
+, makeWrapper
+, stdenv
+, xdg-utils
+}:
+buildGoModule rec {
+  pname = "aws-vault";
+  version = "7.2.0";
+
+  src = fetchFromGitHub {
+    owner = "99designs";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-Qs4vxFgehWQYYECBGBSU8YI/BHLwOQUO5wBlNEUzD7c=";
+  };
+
+  vendorHash = "sha256-4bJKDEZlO0DzEzTQ7m+SQuzhe+wKmL6wLueqgSz/46s=";
+
+  nativeBuildInputs = [ installShellFiles makeWrapper ];
+
+  postInstall = ''
+    # make xdg-open overrideable at runtime
+    # aws-vault uses https://github.com/skratchdot/open-golang/blob/master/open/open.go to open links
+    ${lib.optionalString (!stdenv.isDarwin) "wrapProgram $out/bin/aws-vault --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}"}
+    installShellCompletion --cmd aws-vault \
+      --bash $src/contrib/completions/bash/aws-vault.bash \
+      --fish $src/contrib/completions/fish/aws-vault.fish \
+      --zsh $src/contrib/completions/zsh/aws-vault.zsh
+  '';
+
+
+  doCheck = false;
+
+  subPackages = [ "." ];
+
+  # set the version. see: aws-vault's Makefile
+  ldflags = [
+    "-X main.Version=v${version}"
+  ];
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    $out/bin/aws-vault --version 2>&1 | grep ${version} > /dev/null
+  '';
+
+  meta = with lib; {
+    description =
+      "A vault for securely storing and accessing AWS credentials in development environments";
+    mainProgram = "aws-vault";
+    homepage = "https://github.com/99designs/aws-vault";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zimbatm ];
+  };
+}
diff --git a/pkgs/tools/admin/aws-vault/default.nix b/pkgs/tools/admin/aws-vault/default.nix
deleted file mode 100644
index 20d0667b70e2..000000000000
--- a/pkgs/tools/admin/aws-vault/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, lib
-, makeWrapper
-, stdenv
-, xdg-utils
-}:
-buildGoModule rec {
-  pname = "aws-vault";
-  version = "7.2.0";
-
-  src = fetchFromGitHub {
-    owner = "99designs";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-Qs4vxFgehWQYYECBGBSU8YI/BHLwOQUO5wBlNEUzD7c=";
-  };
-
-  vendorHash = "sha256-4bJKDEZlO0DzEzTQ7m+SQuzhe+wKmL6wLueqgSz/46s=";
-
-  nativeBuildInputs = [ installShellFiles makeWrapper ];
-
-  postInstall = ''
-    # make xdg-open overrideable at runtime
-    # aws-vault uses https://github.com/skratchdot/open-golang/blob/master/open/open.go to open links
-    ${lib.optionalString (!stdenv.isDarwin) "wrapProgram $out/bin/aws-vault --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}"}
-    installShellCompletion --cmd aws-vault \
-      --bash $src/contrib/completions/bash/aws-vault.bash \
-      --fish $src/contrib/completions/fish/aws-vault.fish \
-      --zsh $src/contrib/completions/zsh/aws-vault.zsh
-  '';
-
-
-  doCheck = false;
-
-  subPackages = [ "." ];
-
-  # set the version. see: aws-vault's Makefile
-  ldflags = [
-    "-X main.Version=v${version}"
-  ];
-
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    $out/bin/aws-vault --version 2>&1 | grep ${version} > /dev/null
-  '';
-
-  meta = with lib; {
-    description =
-      "A vault for securely storing and accessing AWS credentials in development environments";
-    mainProgram = "aws-vault";
-    homepage = "https://github.com/99designs/aws-vault";
-    license = licenses.mit;
-    maintainers = with maintainers; [ zimbatm ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7212c7bbb7e..f4f4d7e61394 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3304,8 +3304,6 @@ with pkgs;
 
   aws-sso-creds = callPackage ../tools/admin/aws-sso-creds { };
 
-  aws-vault = callPackage ../tools/admin/aws-vault { };
-
   iamy = callPackage ../tools/admin/iamy { };
 
   iam-policy-json-to-terraform = callPackage ../tools/misc/iam-policy-json-to-terraform { };
