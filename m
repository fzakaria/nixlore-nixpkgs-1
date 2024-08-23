From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] containerlab: move to by-name
Date: Fri, 23 Aug 2024 03:27:20 +0000
Message-ID: <336679.patch.9377b40c509b@nixpkgs.nixlore.dev>
In-Reply-To: <336679@nixpkgs.nixlore.dev>
References: <336679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336679/commits/9377b40c509bddf7ad2c1ee7ae51fcf4a76501af
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containerlab/package.nix      | 47 +++++++++++++++++++
 .../tools/networking/containerlab/default.nix | 47 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/co/containerlab/package.nix
 delete mode 100644 pkgs/tools/networking/containerlab/default.nix

diff --git a/pkgs/by-name/co/containerlab/package.nix b/pkgs/by-name/co/containerlab/package.nix
new file mode 100644
index 000000000000..b0b639c8d718
--- /dev/null
+++ b/pkgs/by-name/co/containerlab/package.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+}:
+
+buildGoModule rec {
+  pname = "containerlab";
+  version = "0.56.0";
+
+  src = fetchFromGitHub {
+    owner = "srl-labs";
+    repo = "containerlab";
+    rev = "v${version}";
+    hash = "sha256-7jQvfEplGIwTtIAOBc6R5OfcxPQuEbBnzBoAI9mE+7E=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  vendorHash = "sha256-SPxpi9jG3Xtit9JOAv0xWd89qWJZXeIjMwoNTkVeDgk=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X" "github.com/srl-labs/containerlab/cmd.version=${version}"
+    "-X" "github.com/srl-labs/containerlab/cmd.commit=${src.rev}"
+    "-X" "github.com/srl-labs/containerlab/cmd.date=1970-01-01T00:00:00Z"
+  ];
+
+  postInstall = ''
+    local INSTALL="$out/bin/containerlab"
+    installShellCompletion --cmd containerlab \
+      --bash <($out/bin/containerlab completion bash) \
+      --fish <($out/bin/containerlab completion fish) \
+      --zsh <($out/bin/containerlab completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "Container-based networking lab";
+    homepage = "https://containerlab.dev/";
+    changelog = "https://github.com/srl-labs/containerlab/releases/tag/${src.rev}";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "containerlab";
+  };
+}
diff --git a/pkgs/tools/networking/containerlab/default.nix b/pkgs/tools/networking/containerlab/default.nix
deleted file mode 100644
index b0b639c8d718..000000000000
--- a/pkgs/tools/networking/containerlab/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-}:
-
-buildGoModule rec {
-  pname = "containerlab";
-  version = "0.56.0";
-
-  src = fetchFromGitHub {
-    owner = "srl-labs";
-    repo = "containerlab";
-    rev = "v${version}";
-    hash = "sha256-7jQvfEplGIwTtIAOBc6R5OfcxPQuEbBnzBoAI9mE+7E=";
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  vendorHash = "sha256-SPxpi9jG3Xtit9JOAv0xWd89qWJZXeIjMwoNTkVeDgk=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X" "github.com/srl-labs/containerlab/cmd.version=${version}"
-    "-X" "github.com/srl-labs/containerlab/cmd.commit=${src.rev}"
-    "-X" "github.com/srl-labs/containerlab/cmd.date=1970-01-01T00:00:00Z"
-  ];
-
-  postInstall = ''
-    local INSTALL="$out/bin/containerlab"
-    installShellCompletion --cmd containerlab \
-      --bash <($out/bin/containerlab completion bash) \
-      --fish <($out/bin/containerlab completion fish) \
-      --zsh <($out/bin/containerlab completion zsh)
-  '';
-
-  meta = with lib; {
-    description = "Container-based networking lab";
-    homepage = "https://containerlab.dev/";
-    changelog = "https://github.com/srl-labs/containerlab/releases/tag/${src.rev}";
-    license = licenses.bsd3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ aaronjheng ];
-    mainProgram = "containerlab";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea869ed21a37..92d9cb16efef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -525,8 +525,6 @@ with pkgs;
 
   conserver = callPackage ../tools/misc/conserver { };
 
-  containerlab = callPackage ../tools/networking/containerlab { };
-
   coolercontrol = recurseIntoAttrs (callPackage ../applications/system/coolercontrol { });
 
   confetty = callPackage ../applications/misc/confetty { };
