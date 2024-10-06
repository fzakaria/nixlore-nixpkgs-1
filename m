From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] runme: move to pkgs/by-name
Date: Sun, 06 Oct 2024 05:13:41 +0000
Message-ID: <346800.patch.8440e7f3437c@nixpkgs.nixlore.dev>
In-Reply-To: <346800@nixpkgs.nixlore.dev>
References: <346800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346800/commits/8440e7f3437ca28c3ecccb23779b03c93edde5b9
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ru/runme/package.nix             | 80 +++++++++++++++++++
 pkgs/development/tools/misc/runme/default.nix | 80 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 80 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/ru/runme/package.nix
 delete mode 100644 pkgs/development/tools/misc/runme/default.nix

diff --git a/pkgs/by-name/ru/runme/package.nix b/pkgs/by-name/ru/runme/package.nix
new file mode 100644
index 000000000000..467e5dced1b9
--- /dev/null
+++ b/pkgs/by-name/ru/runme/package.nix
@@ -0,0 +1,80 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, nodejs
+, python3
+, runtimeShell
+, stdenv
+, testers
+, runme
+}:
+
+buildGoModule rec {
+  pname = "runme";
+  version = "3.7.1";
+
+  src = fetchFromGitHub {
+    owner = "stateful";
+    repo = "runme";
+    rev = "v${version}";
+    hash = "sha256-b1HP5JCtQFA0+GIkMswb8o3k9zbD5sLrLR7yz8UivLk=";
+  };
+
+  vendorHash = "sha256-qOM66jiSjAU5e6eGrM8kgJxWJzxwgHpLadx5pTjNFOs=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  nativeCheckInputs = [
+    nodejs
+    python3
+  ];
+
+  subPackages = [
+    "."
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/stateful/runme/v3/internal/version.BuildDate=1970-01-01T00:00:00Z"
+    "-X=github.com/stateful/runme/v3/internal/version.BuildVersion=${version}"
+    "-X=github.com/stateful/runme/v3/internal/version.Commit=${src.rev}"
+  ];
+
+  # checkFlags = [
+  #   "-ldflags=-X=github.com/stateful/runme/v3/internal/version.BuildVersion=${version}"
+  # ];
+
+  # tests fail to access /etc/bashrc on darwin
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  postPatch = ''
+    substituteInPlace testdata/{categories/basic,runall/basic,script/basic}.txtar \
+      --replace-fail /bin/bash "${runtimeShell}"
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd runme \
+      --bash <($out/bin/runme completion bash) \
+      --fish <($out/bin/runme completion fish) \
+      --zsh <($out/bin/runme completion zsh)
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = runme;
+    };
+  };
+
+  meta = with lib; {
+    description = "Execute commands inside your runbooks, docs, and READMEs";
+    mainProgram = "runme";
+    homepage = "https://runme.dev";
+    changelog = "https://github.com/stateful/runme/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ figsoda ];
+  };
+}
diff --git a/pkgs/development/tools/misc/runme/default.nix b/pkgs/development/tools/misc/runme/default.nix
deleted file mode 100644
index 467e5dced1b9..000000000000
--- a/pkgs/development/tools/misc/runme/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, nodejs
-, python3
-, runtimeShell
-, stdenv
-, testers
-, runme
-}:
-
-buildGoModule rec {
-  pname = "runme";
-  version = "3.7.1";
-
-  src = fetchFromGitHub {
-    owner = "stateful";
-    repo = "runme";
-    rev = "v${version}";
-    hash = "sha256-b1HP5JCtQFA0+GIkMswb8o3k9zbD5sLrLR7yz8UivLk=";
-  };
-
-  vendorHash = "sha256-qOM66jiSjAU5e6eGrM8kgJxWJzxwgHpLadx5pTjNFOs=";
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  nativeCheckInputs = [
-    nodejs
-    python3
-  ];
-
-  subPackages = [
-    "."
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=github.com/stateful/runme/v3/internal/version.BuildDate=1970-01-01T00:00:00Z"
-    "-X=github.com/stateful/runme/v3/internal/version.BuildVersion=${version}"
-    "-X=github.com/stateful/runme/v3/internal/version.Commit=${src.rev}"
-  ];
-
-  # checkFlags = [
-  #   "-ldflags=-X=github.com/stateful/runme/v3/internal/version.BuildVersion=${version}"
-  # ];
-
-  # tests fail to access /etc/bashrc on darwin
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  postPatch = ''
-    substituteInPlace testdata/{categories/basic,runall/basic,script/basic}.txtar \
-      --replace-fail /bin/bash "${runtimeShell}"
-  '';
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd runme \
-      --bash <($out/bin/runme completion bash) \
-      --fish <($out/bin/runme completion fish) \
-      --zsh <($out/bin/runme completion zsh)
-  '';
-
-  passthru.tests = {
-    version = testers.testVersion {
-      package = runme;
-    };
-  };
-
-  meta = with lib; {
-    description = "Execute commands inside your runbooks, docs, and READMEs";
-    mainProgram = "runme";
-    homepage = "https://runme.dev";
-    changelog = "https://github.com/stateful/runme/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ figsoda ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29470d404dc0..6e1208ce5817 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11978,8 +11978,6 @@ with pkgs;
 
   rund = callPackage ../development/tools/rund { };
 
-  runme = callPackage ../development/tools/misc/runme { };
-
   runzip = callPackage ../tools/archivers/runzip { };
 
   ruplacer = callPackage ../tools/text/ruplacer {
