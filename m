From: "Cody P Schafer" <dev@codyps.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] natscli: set `main.version=${version}`
Date: Wed, 02 Oct 2024 20:35:22 +0000
Message-ID: <346008.patch.6572a49f3c8b@nixpkgs.nixlore.dev>
In-Reply-To: <346008@nixpkgs.nixlore.dev>
References: <346008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346008/commits/6572a49f3c8ba5e1e3aba47c3e86a9c313fa8171
X-GitHub-Login: codyps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, `natscli --version` reports its version as "development"
instead of the version number.

Adds versionCheckHook to verify.
---
 pkgs/tools/system/natscli/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/system/natscli/default.nix b/pkgs/tools/system/natscli/default.nix
index 613976bcbd9e..68787caff7b2 100644
--- a/pkgs/tools/system/natscli/default.nix
+++ b/pkgs/tools/system/natscli/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, versionCheckHook
 }:
 
 buildGoModule rec {
@@ -16,6 +17,14 @@ buildGoModule rec {
 
   vendorHash = "sha256-T6VcyklwfRS012ZRzqxkahn9YYrQGky/znTqLIkAoK0=";
 
+  ldflags = [
+    "-X main.version=${version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/nats";
+
   meta = with lib; {
     description = "NATS Command Line Interface";
     homepage = "https://github.com/nats-io/natscli";
