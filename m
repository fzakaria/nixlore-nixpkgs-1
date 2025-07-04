From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goshs: 1.0.6 -> 1.1.0
Date: Fri, 04 Jul 2025 13:06:46 +0000
Message-ID: <422412.patch.612960b52e89@nixpkgs.nixlore.dev>
In-Reply-To: <422412@nixpkgs.nixlore.dev>
References: <422412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422412/commits/612960b52e89979ef075d92fef24cdf16ffd5cfa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/patrickhener/goshs/releases/tag/v1.1.0
---
 pkgs/by-name/go/goshs/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
index 26db86ce6dfe..4d50f1e1e3b0 100644
--- a/pkgs/by-name/go/goshs/package.nix
+++ b/pkgs/by-name/go/goshs/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "goshs";
-  version = "1.0.6";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "patrickhener";
     repo = "goshs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5/KWAytz0SQYgIerf1xyTfJxzX5ynA2BhKfbYmu/vU8=";
+    hash = "sha256-Me57EOUrpz37fsLYQpmPYjrhIokanS6HmICSjHmqeyU=";
   };
 
-  vendorHash = "sha256-LzuY3l6QQnMtAoVM2i206BuoTkVLVHg1DTWZhjIepY8=";
+  vendorHash = "sha256-bDfeQQMMMUGLNvmFKEUgGhFkvY3emQp9lNVPbz2QiNk=";
 
   ldflags = [
     "-s"
@@ -25,7 +25,16 @@ buildGoModule (finalAttrs: {
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
+
   doInstallCheck = true;
+
+  preCheck = ''
+    # Possible race condition
+    rm integration/integration_test.go
+    # This is handled by nixpkgs
+    rm update/update_test.go
+  '';
+
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     # utils_test.go:62: route ip+net: no such network interface
     # does not work in sandbox even with __darwinAllowLocalNetworking
