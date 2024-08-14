From: "elythh" <gwen@omg.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] affine: v0.16.0 -> v0.16.3 https://github.com/toeverything/AFFiNE/releases/tag/v0.16.3
Date: Wed, 14 Aug 2024 17:32:41 +0000
Message-ID: <334672.patch.8bcd2f99b38b@nixpkgs.nixlore.dev>
In-Reply-To: <334672@nixpkgs.nixlore.dev>
References: <334672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334672/commits/8bcd2f99b38b49c7c52840be758c9c887a2cb99e
X-GitHub-Login: elythh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 28 +++++++++++++++++-----------
 pkgs/by-name/af/affine/package.nix |  4 ++--
 2 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 835dffcc1e31..7769280eef2e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2,18 +2,18 @@
   List of NixOS maintainers.
    ```nix
    handle = {
-     # Required
-     name = "Your name";
+   # Required
+   name = "Your name";
 
-     # Optional, but at least one of email, matrix or githubId must be given
-     email = "address@example.org";
-     matrix = "@user:example.org";
-     github = "GithubUsername";
-     githubId = your-github-id;
+   # Optional, but at least one of email, matrix or githubId must be given
+   email = "address@example.org";
+   matrix = "@user:example.org";
+   github = "GithubUsername";
+   githubId = your-github-id;
 
-     keys = [{
+   keys = [{
        fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
-     }];
+   }];
    };
    ```
 
@@ -30,14 +30,14 @@
    Specifying a GitHub account ensures that you automatically:
    - get invited to the @NixOS/nixpkgs-maintainers team ;
    - once you are part of the @NixOS org, OfBorg will request you review
-     pull requests that modify a package for which you are a maintainer.
+   pull requests that modify a package for which you are a maintainer.
 
    `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
 
    If `github` begins with a numeral, `handle` should be prefixed with an underscore.
    ```nix
    _1example = {
-     github = "1example";
+   github = "1example";
    };
    ```
 
@@ -5975,6 +5975,12 @@
     githubId = 101974839;
     email = "elysasrc@proton.me";
   };
+  elythh = {
+    name = "gwen";
+    github = "elythh";
+    githubId = 50964650;
+    email = "gwen@ommg.lol";
+  };
   emantor = {
     email = "rouven+nixos@czerwinskis.de";
     github = "Emantor";
diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
index af1e981e0ca5..91ab6fa6727d 100644
--- a/pkgs/by-name/af/affine/package.nix
+++ b/pkgs/by-name/af/affine/package.nix
@@ -16,10 +16,8 @@ stdenvNoCC.mkDerivation (finalAttrs: let
   };
 in {
   pname = "affine";
-  version = "0.16.0";
   src = fetchurl {
     url = "https://github.com/toeverything/AFFiNE/releases/download/v${finalAttrs.version}/affine-${finalAttrs.version}-stable-linux-x64.zip";
-    hash = "sha256-6F6BzEnseqdzkEUVgUa9eu7MkyNsvucK9lGL+dsKhwc=";
   };
   nativeBuildInputs = [
     copyDesktopItems
@@ -55,6 +53,8 @@ in {
       system for all the building blocks that assemble your knowledge
       base and much more -- wiki, knowledge management, presentation
       and digital assets
+    version = "0.16.3";
+      hash = "sha256-D76M++GyVIz/zF8gq/T7gdHUhczAheuSdpd5bfOKWDs=";
     '';
     homepage = "https://affine.pro/";
     downloadPage = "https://affine.pro/download";
