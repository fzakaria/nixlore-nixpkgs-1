From: "Shaw Vrana" <shaw@vranix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-policy-agent: 0.66.0 -> 0.69.0
Date: Wed, 16 Oct 2024 18:55:02 +0000
Message-ID: <349111.patch.7f9b9e5eddc0@nixpkgs.nixlore.dev>
In-Reply-To: <349111@nixpkgs.nixlore.dev>
References: <349111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349111/commits/7f9b9e5eddc018e565ae510c6f8dea9dc556484b
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolves #349077
---
 .../tools/open-policy-agent/default.nix            | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/open-policy-agent/default.nix b/pkgs/development/tools/open-policy-agent/default.nix
index 4b11dd7576dd..e7e53652fe29 100644
--- a/pkgs/development/tools/open-policy-agent/default.nix
+++ b/pkgs/development/tools/open-policy-agent/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , buildGoModule
 , fetchFromGitHub
-, fetchpatch
 , installShellFiles
 
 , enableWasmEval ? false
@@ -12,24 +11,15 @@ assert enableWasmEval && stdenv.hostPlatform.isDarwin -> builtins.throw "buildin
 
 buildGoModule rec {
   pname = "open-policy-agent";
-  version = "0.66.0";
+  version = "0.69.0";
 
   src = fetchFromGitHub {
     owner = "open-policy-agent";
     repo = "opa";
     rev = "v${version}";
-    hash = "sha256-fx7k6KvL0uy2NXLDLpCnN1ux9MGEO1CbX6TdLweVzag=";
+    hash = "sha256-AEh6HBDLQYptBw68SQurPuWADxL5x5OirtJGQ+UKXdU=";
   };
 
-  patches = [
-    # fix tests in 1.22.5
-    # https://github.com/open-policy-agent/opa/pull/6845
-    (fetchpatch {
-      url = "https://github.com/open-policy-agent/opa/commit/956358516c23b1f33f6667961e20aca65b91355b.patch";
-      hash = "sha256-1nfMwJwbYfdLg9j4ppP1IWdDeFq6vhXcDKr6uprP53U=";
-    })
-  ];
-
   vendorHash = null;
 
   nativeBuildInputs = [ installShellFiles ];
