From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gitea-actions-runner: move to pkgs/by-name
Date: Tue, 24 Sep 2024 19:49:49 +0000
Message-ID: <344285.patch.67f0c6370039@nixpkgs.nixlore.dev>
In-Reply-To: <344285@nixpkgs.nixlore.dev>
References: <344285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344285/commits/67f0c6370039ea17d85b76544ff13662bbb2114f
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gi/gitea-actions-runner/package.nix       | 41 +++++++++++++++++++
 .../gitea-actions-runner/default.nix          | 41 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/gi/gitea-actions-runner/package.nix
 delete mode 100644 pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix

diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
new file mode 100644
index 000000000000..10e07234aafa
--- /dev/null
+++ b/pkgs/by-name/gi/gitea-actions-runner/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, fetchFromGitea
+, buildGoModule
+, testers
+, gitea-actions-runner
+}:
+
+buildGoModule rec {
+  pname = "gitea-actions-runner";
+  version = "0.2.10";
+
+  src = fetchFromGitea {
+    domain = "gitea.com";
+    owner = "gitea";
+    repo = "act_runner";
+    rev = "v${version}";
+    hash = "sha256-YRWFBMHw9Fcmzkmglh2I1kXJkAAivqvCBcenLTjE/bI=";
+  };
+
+  vendorHash = "sha256-8sdSQhg9DnRLgghDZzWrUMM4vjinhCgu3dTKU7MBVQU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X gitea.com/gitea/act_runner/internal/pkg/ver.version=v${version}"
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = gitea-actions-runner;
+    version = "v${version}";
+  };
+
+  meta = with lib; {
+    mainProgram = "act_runner";
+    maintainers = with maintainers; [ techknowlogick ];
+    license = licenses.mit;
+    changelog = "https://gitea.com/gitea/act_runner/releases/tag/v${version}";
+    homepage = "https://gitea.com/gitea/act_runner";
+    description = "Runner for Gitea based on act";
+  };
+}
diff --git a/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix b/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix
deleted file mode 100644
index 10e07234aafa..000000000000
--- a/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, fetchFromGitea
-, buildGoModule
-, testers
-, gitea-actions-runner
-}:
-
-buildGoModule rec {
-  pname = "gitea-actions-runner";
-  version = "0.2.10";
-
-  src = fetchFromGitea {
-    domain = "gitea.com";
-    owner = "gitea";
-    repo = "act_runner";
-    rev = "v${version}";
-    hash = "sha256-YRWFBMHw9Fcmzkmglh2I1kXJkAAivqvCBcenLTjE/bI=";
-  };
-
-  vendorHash = "sha256-8sdSQhg9DnRLgghDZzWrUMM4vjinhCgu3dTKU7MBVQU=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X gitea.com/gitea/act_runner/internal/pkg/ver.version=v${version}"
-  ];
-
-  passthru.tests.version = testers.testVersion {
-    package = gitea-actions-runner;
-    version = "v${version}";
-  };
-
-  meta = with lib; {
-    mainProgram = "act_runner";
-    maintainers = with maintainers; [ techknowlogick ];
-    license = licenses.mit;
-    changelog = "https://gitea.com/gitea/act_runner/releases/tag/v${version}";
-    homepage = "https://gitea.com/gitea/act_runner";
-    description = "Runner for Gitea based on act";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bcc9af48f461..8f58c30e4fc2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7980,8 +7980,6 @@ with pkgs;
 
   git-latexdiff = callPackage ../tools/typesetting/git-latexdiff { };
 
-  gitea-actions-runner = callPackage ../development/tools/continuous-integration/gitea-actions-runner { };
-
   gokart = callPackage ../development/tools/gokart { };
 
   gl2ps = callPackage ../development/libraries/gl2ps { };
