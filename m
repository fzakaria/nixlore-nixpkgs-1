From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] natscli: 0.1.6 -> 0.2.0
Date: Wed, 02 Apr 2025 07:25:19 +0000
Message-ID: <395407.patch.d183f42219c4@nixpkgs.nixlore.dev>
In-Reply-To: <395407@nixpkgs.nixlore.dev>
References: <395407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395407/commits/d183f42219c4cf7782ff636f4a5901c0b6a1e249
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nats-io/natscli/compare/refs/tags/v0.1.6...v0.2.0

Changelog: https://github.com/nats-io/natscli/releases/tag/v0.2.0
---
 pkgs/by-name/na/natscli/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/na/natscli/package.nix b/pkgs/by-name/na/natscli/package.nix
index 282287602a12..48bb782524c9 100644
--- a/pkgs/by-name/na/natscli/package.nix
+++ b/pkgs/by-name/na/natscli/package.nix
@@ -7,30 +7,40 @@
 
 buildGoModule rec {
   pname = "natscli";
-  version = "0.1.6";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "nats-io";
     repo = "natscli";
     tag = "v${version}";
-    hash = "sha256-kdoBHTJq/Sj27BOD4NFDVpMlywG5H7vGRS6uUbPscOY=";
+    hash = "sha256-Ya3nNgPa9MEiDDwoBv8oXi7+Hji9fhUNIm55jJ6w++8=";
   };
 
-  vendorHash = "sha256-RM0PskgKT+n2EQkoIwIbCAwh03TLdcwj7g8AjXBeZPY=";
+  vendorHash = "sha256-NLsIX0B2YKGNWeAuKIQUs/2sXokUr6PYO5qvvfbbN1Y=";
 
   ldflags = [
-    "-X main.version=${version}"
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
+
+  preCheck = ''
+    # Remove tests that depend on CLI output
+    substituteInPlace internal/asciigraph/asciigraph_test.go \
+      --replace-fail "TestPlot" "SkipPlot"
+  '';
+
   doInstallCheck = true;
+
   versionCheckProgram = "${placeholder "out"}/bin/nats";
 
   meta = with lib; {
     description = "NATS Command Line Interface";
     homepage = "https://github.com/nats-io/natscli";
     changelog = "https://github.com/nats-io/natscli/releases/tag/v${version}";
-    license = with licenses; [ asl20 ];
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
     mainProgram = "nats";
   };
