From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] gh-markdown-preview: move to by-name
Date: Wed, 31 Jul 2024 20:35:28 +0000
Message-ID: <331374.patch.0f05f31b4dea@nixpkgs.nixlore.dev>
In-Reply-To: <331374@nixpkgs.nixlore.dev>
References: <331374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331374/commits/0f05f31b4dea7ee3461c162fbe6dde2f5b035027
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gh/gh-markdown-preview/package.nix        | 42 +++++++++++++++++++
 .../misc/gh-markdown-preview/default.nix      | 42 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 42 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/gh/gh-markdown-preview/package.nix
 delete mode 100644 pkgs/tools/misc/gh-markdown-preview/default.nix

diff --git a/pkgs/by-name/gh/gh-markdown-preview/package.nix b/pkgs/by-name/gh/gh-markdown-preview/package.nix
new file mode 100644
index 000000000000..a59865239885
--- /dev/null
+++ b/pkgs/by-name/gh/gh-markdown-preview/package.nix
@@ -0,0 +1,42 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+, gh-markdown-preview
+, testers
+}:
+
+buildGoModule rec {
+  pname = "gh-markdown-preview";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "yusukebe";
+    repo = "gh-markdown-preview";
+    rev = "v${version}";
+    hash = "sha256-WOdcivT9s1yFOF6oXMaIay4i/zOhlBLxCaID8H3hnJw=";
+  };
+
+  vendorHash = "sha256-O6Q9h5zcYAoKLjuzGu7f7UZY0Y5rL2INqFyJT2QZJ/E=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/yusukebe/gh-markdown-preview/cmd.Version=${version}"
+  ];
+
+  # Tests need network
+  doCheck = false;
+
+  passthru.tests = {
+    version = testers.testVersion { package = gh-markdown-preview; };
+  };
+
+  meta = {
+    description = "gh extension to preview Markdown looking like on GitHub";
+    homepage = "https://github.com/yusukebe/gh-markdown-preview";
+    changelog = "https://github.com/yusukebe/gh-markdown-preview/releases/tag/${src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ amesgen ];
+    mainProgram = "gh-markdown-preview";
+  };
+}
diff --git a/pkgs/tools/misc/gh-markdown-preview/default.nix b/pkgs/tools/misc/gh-markdown-preview/default.nix
deleted file mode 100644
index a59865239885..000000000000
--- a/pkgs/tools/misc/gh-markdown-preview/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildGoModule
-, gh-markdown-preview
-, testers
-}:
-
-buildGoModule rec {
-  pname = "gh-markdown-preview";
-  version = "1.6.0";
-
-  src = fetchFromGitHub {
-    owner = "yusukebe";
-    repo = "gh-markdown-preview";
-    rev = "v${version}";
-    hash = "sha256-WOdcivT9s1yFOF6oXMaIay4i/zOhlBLxCaID8H3hnJw=";
-  };
-
-  vendorHash = "sha256-O6Q9h5zcYAoKLjuzGu7f7UZY0Y5rL2INqFyJT2QZJ/E=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/yusukebe/gh-markdown-preview/cmd.Version=${version}"
-  ];
-
-  # Tests need network
-  doCheck = false;
-
-  passthru.tests = {
-    version = testers.testVersion { package = gh-markdown-preview; };
-  };
-
-  meta = {
-    description = "gh extension to preview Markdown looking like on GitHub";
-    homepage = "https://github.com/yusukebe/gh-markdown-preview";
-    changelog = "https://github.com/yusukebe/gh-markdown-preview/releases/tag/${src.rev}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ amesgen ];
-    mainProgram = "gh-markdown-preview";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7045414b4b86..95edf6d6994c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1787,8 +1787,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  gh-markdown-preview = callPackage ../tools/misc/gh-markdown-preview { };
-
   ghostie = callPackage ../tools/misc/ghostie { };
 
   glooctl = callPackage ../applications/networking/cluster/glooctl { };
