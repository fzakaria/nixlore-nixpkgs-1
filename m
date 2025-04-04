From: "Mitsuo HEIJO" <mitsuo.heijo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gojq: install zsh completion
Date: Fri, 04 Apr 2025 11:28:49 +0000
Message-ID: <396003.patch.ed7eae38b459@nixpkgs.nixlore.dev>
In-Reply-To: <396003@nixpkgs.nixlore.dev>
References: <396003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396003/commits/ed7eae38b4598bd4787aaf198e7c5b89773fdd7e
X-GitHub-Login: johejo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gojq/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/go/gojq/package.nix b/pkgs/by-name/go/gojq/package.nix
index bc2f9dea992c..365b7bc336c0 100644
--- a/pkgs/by-name/go/gojq/package.nix
+++ b/pkgs/by-name/go/gojq/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   testers,
   gojq,
+  installShellFiles,
 }:
 
 buildGoModule rec {
@@ -24,6 +25,12 @@ buildGoModule rec {
     "-w"
   ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd gojq --zsh _gojq
+  '';
+
   passthru.tests.version = testers.testVersion {
     package = gojq;
   };
