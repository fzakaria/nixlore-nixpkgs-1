From: "Leon Barrett" <Leon.Barrett@sony.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] web-ext: fix build by setting NODE_ENV
Date: Sat, 09 Dec 2023 23:29:04 +0000
Message-ID: <273222.patch.1b39bfc9e3da@nixpkgs.nixlore.dev>
In-Reply-To: <273222@nixpkgs.nixlore.dev>
References: <273222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273222/commits/1b39bfc9e3dabc1af75168f419e04df72f3b3d7d
X-GitHub-Login: leon-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [package docs
say](https://github.com/mozilla/web-ext/blob/7.6.2/CONTRIBUTING.md#build-web-ext)
to set `NODE_ENV=production` when running `npm build`.

Without this change, when I run web-ext, it hits a branch that tries to
import a dev dependency and fails with this error:

```
Error [ERR_MODULE_NOT_FOUND]: Cannot find package 'git-rev-sync' ...
```

With this change, web-ext runs as expected.
---
 pkgs/development/tools/web-ext/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/web-ext/default.nix b/pkgs/development/tools/web-ext/default.nix
index acadcd94b57f..c25ca4a13bc6 100644
--- a/pkgs/development/tools/web-ext/default.nix
+++ b/pkgs/development/tools/web-ext/default.nix
@@ -16,6 +16,14 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-KPBKUjCxva11w/E+Qhlx+1vikpCL7Hr9MiKenYHEVSU=";
 
+  # Set `NODE_ENV=production` as described in the docs at
+  # https://github.com/mozilla/web-ext/blob/7.6.2/CONTRIBUTING.md#build-web-ext
+  # (Otherwise, this branch
+  # https://github.com/mozilla/web-ext/blob/7.6.2/src/program.js#L396 will be
+  # reached without git-rev-sync being available, as it's just a dev
+  # dependency.)
+  preBuild = "export NODE_ENV=production";
+
   meta = {
     description = "A command line tool to help build, run, and test web extensions";
     homepage = "https://github.com/mozilla/web-ext";
