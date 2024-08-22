From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sso-cli: skip broken TestServerWithSSL
Date: Thu, 22 Aug 2024 01:44:56 +0000
Message-ID: <336441.patch.2fd6f266041c@nixpkgs.nixlore.dev>
In-Reply-To: <336441@nixpkgs.nixlore.dev>
References: <336441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336441/commits/2fd6f266041c95ecf691fd97ce91981abf5597c1
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-sso-cli/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-sso-cli/package.nix b/pkgs/by-name/aw/aws-sso-cli/package.nix
index 9866bffb07dc..6e5b72b1f2d3 100644
--- a/pkgs/by-name/aw/aws-sso-cli/package.nix
+++ b/pkgs/by-name/aw/aws-sso-cli/package.nix
@@ -32,9 +32,14 @@ buildGoModule rec {
 
   nativeCheckInputs = [ getent ];
 
-  checkFlags = [
-    "-skip=TestAWSConsoleUrl|TestAWSFederatedUrl"
-  ] ++ lib.optionals stdenv.isDarwin [ "--skip=TestDetectShellBash" ];
+  checkFlags = let
+    skippedTests = [
+      "TestAWSConsoleUrl"
+      "TestAWSFederatedUrl"
+      "TestServerWithSSL" # https://github.com/synfinatic/aws-sso-cli/issues/1030 -- remove when version >= 2.x
+    ] ++ lib.optionals stdenv.isDarwin [ "TestDetectShellBash" ];
+  in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
   meta = with lib; {
     homepage = "https://github.com/synfinatic/aws-sso-cli";
