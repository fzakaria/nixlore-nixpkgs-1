From: "commiterate" <111539270+commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nesting: Switch from rec to finalAttrs. Run tests.
Date: Tue, 08 Apr 2025 01:58:48 +0000
Message-ID: <396973.patch.19e1f5afb110@nixpkgs.nixlore.dev>
In-Reply-To: <396973@nixpkgs.nixlore.dev>
References: <396973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396973/commits/19e1f5afb11096b02db38104ebfdfcdd3d2dd91f
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nesting/package.nix | 31 +++++++++++++++--------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ne/nesting/package.nix b/pkgs/by-name/ne/nesting/package.nix
index 1fbc3af9007b..928fec3c059d 100644
--- a/pkgs/by-name/ne/nesting/package.nix
+++ b/pkgs/by-name/ne/nesting/package.nix
@@ -9,32 +9,33 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "nesting";
   version = "0.3.0";
 
   src = fetchFromGitLab {
-    group = "gitlab-org";
-    owner = "fleeting";
+    owner = "gitlab-org/fleeting";
     repo = "nesting";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ejoLld1TmwaqTlSyuzyEVEqLyEehu6g7yc0H0Cvkqp4=";
   };
 
   vendorHash = "sha256-CyXlK/0VWMFlwSfisoaNCRdknasp8faN/K/zdyRhAQQ=";
 
-  subPackages = [ "cmd/nesting" ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
 
-  # See https://gitlab.com/gitlab-org/fleeting/nesting/-/blob/v0.3.0/Makefile?ref_type=tags#L22-24.
-  #
   # Needed for "nesting version" to not show "dev".
-  ldflags = [
-    "-X gitlab.com/gitlab-org/fleeting/nesting.NAME=nesting"
-    "-X gitlab.com/gitlab-org/fleeting/nesting.VERSION=v${version}"
-    "-X gitlab.com/gitlab-org/fleeting/nesting.REVISION=${src.rev}"
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
+  #
+  # https://gitlab.com/gitlab-org/fleeting/nesting/-/blob/v0.3.0/Makefile?ref_type=tags#L22-24
+  ldflags =
+    let
+      ldflagsPackageVariablePrefix = "gitlab.com/gitlab-org/fleeting/nesting";
+    in
+    [
+      "-X ${ldflagsPackageVariablePrefix}.NAME=nesting"
+      "-X ${ldflagsPackageVariablePrefix}.VERSION=${finalAttrs.version}"
+      "-X ${ldflagsPackageVariablePrefix}.REFERENCE=v${finalAttrs.version}"
+    ];
 
   doInstallCheck = true;
 
@@ -57,4 +58,4 @@ buildGoModule rec {
       "x86_64-darwin"
     ];
   };
-}
+})
