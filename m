From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: Link Puppeteer to Chromium
Date: Mon, 15 Jan 2024 08:41:29 +0000
Message-ID: <272592.r1821180835@nixpkgs.nixlore.dev>
In-Reply-To: <272592@nixpkgs.nixlore.dev>
References: <272592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272592#pullrequestreview-1821180835
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for fixing the package. Fix looks good to me but I'll made some comments and requested few changes. After that, I am good to merge this PR.

Here is the example of using `finalAttrs` function plus some other changes I requested:

```diff
diff --git a/pkgs/by-name/aw/aws-azure-login/package.nix b/pkgs/by-name/aw/aws-azure-login/package.nix
index e6eaa7fde372..164be566ee2f 100644
--- a/pkgs/by-name/aw/aws-azure-login/package.nix
+++ b/pkgs/by-name/aw/aws-azure-login/package.nix
@@ -1,28 +1,28 @@
 { lib
+, runCommand
 , stdenv
-, callPackage
+
 , chromium
 , fetchFromGitHub
 , fetchYarnDeps
 , makeWrapper
 , nodejs
-, pkgs
 , prefetch-yarn-deps
 , yarn
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "aws-azure-login";
   version = "3.6.1";

   src = fetchFromGitHub {
     owner = "aws-azure-login";
     repo = "aws-azure-login";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-PvPnqaKD98h3dCjEOwF+Uc86xCJzn2b9XNHHn13h/2Y=";
   };

   offlineCache = fetchYarnDeps {
-    yarnLock = "${src}/yarn.lock";
+    yarnLock = "${finalAttrs.src}/yarn.lock";
     hash = "sha256-SXQPRzF6b1FJl5HkyXNm3kGoNSDXux+0RYXBX93mOts=";
   };

@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
   '';

   passthru.tests.aws-azure-login =
-    pkgs.runCommand "${pname}-tests"
+    runCommand "${finalAttrs.pname}-tests"
       {
         HOME = "/tmp/home";
       } ''
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
       azure_default_remember_me=false
       EOF

-      ! ${lib.getExe pkgs.aws-azure-login} --profile=my-profile 2> stderr
+      ! ${lib.getExe finalAttrs.finalPackage} --profile=my-profile 2> stderr
       [[ "$(cat stderr)" == 'Unable to recognize page state! A screenshot has been dumped to aws-azure-login-unrecognized-state.png. If this problem persists, try running with --mode=gui or --mode=debug' ]]

       touch $out
@@ -98,4 +98,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ l0b0 ];
     platforms = lib.platforms.all;
   };
-}
+})
```
