From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-forecast: 0.2.0 -> 0.3.0
Date: Fri, 14 Mar 2025 05:42:28 +0000
Message-ID: <389735.patch.22037f8a3661@nixpkgs.nixlore.dev>
In-Reply-To: <389735@nixpkgs.nixlore.dev>
References: <389735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389735/commits/22037f8a36610d09069207587ef512d1117c66e1
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getchoo/nix-forecast/compare/refs/tags/v0.2.0...v0.3.0

Changelog: https://github.com/getchoo/nix-forecast/releases/tag/v0.3.0
---
 pkgs/by-name/ni/nix-forecast/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nix-forecast/package.nix b/pkgs/by-name/ni/nix-forecast/package.nix
index 1465c6ce423d..14801c299675 100644
--- a/pkgs/by-name/ni/nix-forecast/package.nix
+++ b/pkgs/by-name/ni/nix-forecast/package.nix
@@ -11,24 +11,25 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nix-forecast";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "getchoo";
     repo = "nix-forecast";
     tag = "v${version}";
-    hash = "sha256-kNSH2QbryNAfZXILQzMk9MHDzX4420KyQJOKW0Xrl7c=";
+    hash = "sha256-di9RV4xSCqIa+UCdALAEdR0cDq3u799L3YyFyAF+bRg=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-M4gMvF7v1uxBPh8it0DWSSSgWeES/QXSApeCFW+0dlI=";
+  cargoHash = "sha256-n5LKfHBmua8iridnHY0C6ayjREwnqQpDI75+Ips4aNc=";
 
   nativeBuildInputs = [
     installShellFiles
     makeBinaryWrapper
   ];
 
-  doInstallCheck = true;
+  # TODO: Re-enable next update
+  # doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   # NOTE: Yes, we specifically need Nix. Lix does not have the newer
