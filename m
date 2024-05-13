From: "zach" <zach@dylibso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extism-cli: 1.3.0 -> 1.4.0
Date: Mon, 13 May 2024 19:12:17 +0000
Message-ID: <311446.patch.dfcccd136664@nixpkgs.nixlore.dev>
In-Reply-To: <311446@nixpkgs.nixlore.dev>
References: <311446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311446/commits/dfcccd136664dacabb84363536cdf12d705bcc7e
X-GitHub-Login: zshipko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update default.nix

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/development/tools/extism-cli/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/extism-cli/default.nix b/pkgs/development/tools/extism-cli/default.nix
index ebdce3ef60b8..b9ca4160fe3e 100644
--- a/pkgs/development/tools/extism-cli/default.nix
+++ b/pkgs/development/tools/extism-cli/default.nix
@@ -7,21 +7,21 @@
 
 buildGoModule rec {
   pname = "extism-cli";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "extism";
     repo = "cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-wHEbTK7bYFOI+I7vQqgku4nkpD87zD7SoU/wpmHqets=";
+    hash = "sha256-F+Kb9ZAgHkw5kcOSt2Q8Lm+B8B4VPkr4FVYbe6HD+is=";
   };
 
-  modRoot = "./extism";
-
-  vendorHash = "sha256-js8A0AQPpcj1nBNUiSFJ0OlrqDD7AbV/UNHvxBfHG6c=";
+  vendorHash = "sha256-/faWWYwY7oxbIOoqpyXC+EU4gECl/o34M+SFyfMOWj8=";
 
   nativeBuildInputs = [ installShellFiles ];
 
+  subPackages = [ "./extism" ];
+
   doCheck = false; # Tests require network access
 
   postInstall = ''
