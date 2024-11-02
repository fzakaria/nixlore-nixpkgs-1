From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] go-chromecast: adopt and other improvements
Date: Sat, 02 Nov 2024 01:22:54 +0000
Message-ID: <353037.patch.90e636c1ba02@nixpkgs.nixlore.dev>
In-Reply-To: <353037@nixpkgs.nixlore.dev>
References: <353037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353037/commits/90e636c1ba028ed26a1d26d8a91080be5f6b20b3
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- adopt (no hardware to test)
- add `versionCheckHook`
- add shell completions with `installShellFiles`
- other improvements
---
 .../video/go-chromecast/default.nix           | 38 +++++++++++++++----
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/go-chromecast/default.nix b/pkgs/applications/video/go-chromecast/default.nix
index 0c00eb04380e..52a8321c300e 100644
--- a/pkgs/applications/video/go-chromecast/default.nix
+++ b/pkgs/applications/video/go-chromecast/default.nix
@@ -2,6 +2,9 @@
   lib,
   buildGo122Module,
   fetchFromGitHub,
+  installShellFiles,
+  stdenvNoCC,
+  versionCheckHook,
 }:
 
 # "go test" fails with go 1.23
@@ -11,26 +14,45 @@ buildGo122Module rec {
 
   src = fetchFromGitHub {
     owner = "vishen";
-    repo = pname;
-    rev = "v${version}";
+    repo = "go-chromecast";
+    rev = "refs/tags/v${version}";
     hash = "sha256-Kzo8iWj4mtnX1Jxm2sLsnmEOmpzScxWHZ/sLYYm3vQI=";
   };
 
   vendorHash = "sha256-cEUlCR/xtPJJSWplV1COwV6UfzSmVArF4V0pJRk+/Og=";
 
+  CGO_ENABLED = 0;
+
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version}"
-    "-X main.commit=${src.rev}"
-    "-X main.date=unknown"
+    "-X=main.version=${version}"
+    "-X=main.commit=${src.rev}"
+    "-X=main.date=unknown"
   ];
 
-  meta = with lib; {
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
     homepage = "https://github.com/vishen/go-chromecast";
     description = "CLI for Google Chromecast, Home devices and Cast Groups";
-    license = licenses.asl20;
-    maintainers = [ ];
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.zi3m5f ];
     mainProgram = "go-chromecast";
   };
 }
