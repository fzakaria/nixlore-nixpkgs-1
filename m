From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] python3Packages.pandas: use the locale specification from buildPythonPackage
Date: Thu, 20 Feb 2025 22:07:32 +0000
Message-ID: <383766.patch.13475c2ed68a@nixpkgs.nixlore.dev>
In-Reply-To: <383766@nixpkgs.nixlore.dev>
References: <383766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383766/commits/13475c2ed68afdae8e46dc9eae8f71a291cdf69b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove glibcLocale from nativeCheckInputs,
without which the package still builds.
---
 pkgs/development/python-modules/pandas/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 2a96029a4139..122d5d1b538d 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -53,7 +53,6 @@
   # tests
   adv_cmds,
   glibc,
-  glibcLocales,
   hypothesis,
   pytestCheckHook,
   pytest-xdist,
@@ -179,7 +178,6 @@ let
 
     nativeCheckInputs =
       [
-        glibcLocales
         hypothesis
         pytest-asyncio
         pytest-xdist
@@ -231,7 +229,6 @@ let
     preCheck =
       ''
         export HOME=$TMPDIR
-        export LC_ALL="en_US.UTF-8"
         cd $out/${python.sitePackages}/pandas
       ''
       # TODO: Get locale and clipboard support working on darwin.
