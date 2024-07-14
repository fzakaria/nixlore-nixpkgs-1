From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] lazygit: move to by-name
Date: Sun, 14 Jul 2024 20:47:26 +0000
Message-ID: <327204.patch.ac3f87d98288@nixpkgs.nixlore.dev>
In-Reply-To: <327204@nixpkgs.nixlore.dev>
References: <327204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327204/commits/ac3f87d982880489c78b3f8972837ec472dcdb3b
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazygit/package.nix        | 31 ++++++++++++++++++++++
 pkgs/development/tools/lazygit/default.nix | 31 ----------------------
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 31 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/la/lazygit/package.nix
 delete mode 100644 pkgs/development/tools/lazygit/default.nix

diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
new file mode 100644
index 000000000000..b5f1d5d4a64e
--- /dev/null
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -0,0 +1,31 @@
+{ lib, buildGoModule, fetchFromGitHub, lazygit, testers }:
+
+buildGoModule rec {
+  pname = "lazygit";
+  version = "0.42.0";
+
+  src = fetchFromGitHub {
+    owner = "jesseduffield";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-w5QL+CuMYyTTnNAfWF8jQuQWfjxaw7bANK69Dc+onGk=";
+  };
+
+  vendorHash = null;
+  subPackages = [ "." ];
+
+  ldflags = [ "-X main.version=${version}" "-X main.buildSource=nix" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = lazygit;
+  };
+
+  meta = with lib; {
+    description = "Simple terminal UI for git commands";
+    homepage = "https://github.com/jesseduffield/lazygit";
+    changelog = "https://github.com/jesseduffield/lazygit/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Br1ght0ne equirosa paveloom starsep ];
+    mainProgram = "lazygit";
+  };
+}
diff --git a/pkgs/development/tools/lazygit/default.nix b/pkgs/development/tools/lazygit/default.nix
deleted file mode 100644
index b5f1d5d4a64e..000000000000
--- a/pkgs/development/tools/lazygit/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, lazygit, testers }:
-
-buildGoModule rec {
-  pname = "lazygit";
-  version = "0.42.0";
-
-  src = fetchFromGitHub {
-    owner = "jesseduffield";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-w5QL+CuMYyTTnNAfWF8jQuQWfjxaw7bANK69Dc+onGk=";
-  };
-
-  vendorHash = null;
-  subPackages = [ "." ];
-
-  ldflags = [ "-X main.version=${version}" "-X main.buildSource=nix" ];
-
-  passthru.tests.version = testers.testVersion {
-    package = lazygit;
-  };
-
-  meta = with lib; {
-    description = "Simple terminal UI for git commands";
-    homepage = "https://github.com/jesseduffield/lazygit";
-    changelog = "https://github.com/jesseduffield/lazygit/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne equirosa paveloom starsep ];
-    mainProgram = "lazygit";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f0f259e4170..bc45a788fde3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18776,8 +18776,6 @@ with pkgs;
 
   kythe = callPackage ../development/tools/kythe { };
 
-  lazygit = callPackage ../development/tools/lazygit { };
-
   laminar = callPackage ../development/tools/continuous-integration/laminar { };
 
   lcov = callPackage ../development/tools/analysis/lcov { };
