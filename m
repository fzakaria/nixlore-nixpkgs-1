From: "1adept" <69433209+1adept@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] carapace: add updateScript
Date: Tue, 06 May 2025 15:50:40 +0000
Message-ID: <404674.patch.e1c52b118a25@nixpkgs.nixlore.dev>
In-Reply-To: <404674@nixpkgs.nixlore.dev>
References: <404674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404674/commits/e1c52b118a25411ffdaec21c50adc9f08ce4f790
X-GitHub-Login: 1adept
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/carapace/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/shells/carapace/default.nix b/pkgs/shells/carapace/default.nix
index 2c0bb79aec22..78bdfb951966 100644
--- a/pkgs/shells/carapace/default.nix
+++ b/pkgs/shells/carapace/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   testers,
   carapace,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -33,6 +34,7 @@ buildGoModule (finalAttrs: {
     GOOS= GOARCH= go generate ./...
   '';
 
+  passthru.updateScript = nix-update-script { };
   passthru.tests.version = testers.testVersion { package = carapace; };
 
   meta = with lib; {
