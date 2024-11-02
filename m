From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] go-chromecast: move to pkgs/by-name
Date: Sat, 02 Nov 2024 01:22:55 +0000
Message-ID: <353037.patch.a8214534fd42@nixpkgs.nixlore.dev>
In-Reply-To: <353037@nixpkgs.nixlore.dev>
References: <353037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353037/commits/a8214534fd423e4d67fc64834a90cd414287c5dd
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/go-chromecast/default.nix           | 58 -------------------
 pkgs/by-name/go/go-chromecast/package.nix     | 58 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 58 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/applications/video/go-chromecast/default.nix
 create mode 100644 pkgs/by-name/go/go-chromecast/package.nix

diff --git a/pkgs/applications/video/go-chromecast/default.nix b/pkgs/applications/video/go-chromecast/default.nix
deleted file mode 100644
index 52a8321c300e..000000000000
--- a/pkgs/applications/video/go-chromecast/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  buildGo122Module,
-  fetchFromGitHub,
-  installShellFiles,
-  stdenvNoCC,
-  versionCheckHook,
-}:
-
-# "go test" fails with go 1.23
-buildGo122Module rec {
-  pname = "go-chromecast";
-  version = "0.3.1";
-
-  src = fetchFromGitHub {
-    owner = "vishen";
-    repo = "go-chromecast";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-Kzo8iWj4mtnX1Jxm2sLsnmEOmpzScxWHZ/sLYYm3vQI=";
-  };
-
-  vendorHash = "sha256-cEUlCR/xtPJJSWplV1COwV6UfzSmVArF4V0pJRk+/Og=";
-
-  CGO_ENABLED = 0;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=main.version=${version}"
-    "-X=main.commit=${src.rev}"
-    "-X=main.date=unknown"
-  ];
-
-  doInstallCheck = true;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
-  versionCheckProgramArg = "--version";
-
-  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
-    installShellCompletion --cmd go-chromecast \
-      --bash <($out/bin/go-chromecast completion bash) \
-      --fish <($out/bin/go-chromecast completion fish) \
-      --zsh <($out/bin/go-chromecast completion zsh)
-  '';
-
-  meta = {
-    homepage = "https://github.com/vishen/go-chromecast";
-    description = "CLI for Google Chromecast, Home devices and Cast Groups";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.zi3m5f ];
-    mainProgram = "go-chromecast";
-  };
-}
diff --git a/pkgs/by-name/go/go-chromecast/package.nix b/pkgs/by-name/go/go-chromecast/package.nix
new file mode 100644
index 000000000000..52a8321c300e
--- /dev/null
+++ b/pkgs/by-name/go/go-chromecast/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildGo122Module,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenvNoCC,
+  versionCheckHook,
+}:
+
+# "go test" fails with go 1.23
+buildGo122Module rec {
+  pname = "go-chromecast";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "vishen";
+    repo = "go-chromecast";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Kzo8iWj4mtnX1Jxm2sLsnmEOmpzScxWHZ/sLYYm3vQI=";
+  };
+
+  vendorHash = "sha256-cEUlCR/xtPJJSWplV1COwV6UfzSmVArF4V0pJRk+/Og=";
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+    "-X=main.commit=${src.rev}"
+    "-X=main.date=unknown"
+  ];
+
+  doInstallCheck = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "--version";
+
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    installShellCompletion --cmd go-chromecast \
+      --bash <($out/bin/go-chromecast completion bash) \
+      --fish <($out/bin/go-chromecast completion fish) \
+      --zsh <($out/bin/go-chromecast completion zsh)
+  '';
+
+  meta = {
+    homepage = "https://github.com/vishen/go-chromecast";
+    description = "CLI for Google Chromecast, Home devices and Cast Groups";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.zi3m5f ];
+    mainProgram = "go-chromecast";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84907eb22fbb..5a4708df3c50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5027,8 +5027,6 @@ with pkgs;
 
   gfxreconstruct = callPackage ../tools/graphics/gfxreconstruct { };
 
-  go-chromecast = callPackage ../applications/video/go-chromecast { };
-
   go-containerregistry = callPackage ../development/tools/go-containerregistry { };
   inherit (go-containerregistry) crane gcrane;
 
