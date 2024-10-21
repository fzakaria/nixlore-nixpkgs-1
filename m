From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.coreapi: drop
Date: Mon, 21 Oct 2024 07:38:20 +0000
Message-ID: <350172.patch.9c176962ce00@nixpkgs.nixlore.dev>
In-Reply-To: <350172@nixpkgs.nixlore.dev>
References: <350172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350172/commits/9c176962ce008de18c2bc4565272ec2e1a471005
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coreapi was deprecated by upstream:
https://www.django-rest-framework.org/community/3.9-announcement/#whats-next

Upstream recommends https://www.openapis.org as a replacement.

See also: https://github.com/core-api/core-api/issues/58

Part of #346385
---
 .../manual/release-notes/rl-2411.section.md   |  3 ++
 .../python-modules/coreapi/default.nix        | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 4 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/development/python-modules/coreapi/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index e62065775b91..ac599daae265 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -572,6 +572,9 @@
 
 - `gitaly` (part of `gitlab`) is now using the bundled `git` package instead of `pkgs.git`, to maintain compatibility with GitLab.
 
+- `python3Packages.coreapi` was removed because it was [deprecated upstream](https://www.django-rest-framework.org/community/3.9-announcement/#whats-next).
+  [OpenAPI](https://openapis.org) is the recommended replacement.
+
 - `nixos/gitlab` no longer adds `pkgs.git` to `environment.systemPackages` by default.
 
 - The `replay-sorcery` package and module was removed as it unmaintained upstream. Consider using `gpu-screen-recorder` or `obs-studio` instead.
diff --git a/pkgs/development/python-modules/coreapi/default.nix b/pkgs/development/python-modules/coreapi/default.nix
deleted file mode 100644
index d620f6fb4e22..000000000000
--- a/pkgs/development/python-modules/coreapi/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  django,
-  coreschema,
-  itypes,
-  uritemplate,
-  requests,
-  pytest,
-}:
-
-buildPythonPackage rec {
-  pname = "coreapi";
-  version = "2.3.3";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    repo = "python-client";
-    owner = "core-api";
-    rev = version;
-    sha256 = "1c6chm3q3hyn8fmjv23qgc79ai1kr3xvrrkp4clbqkssn10k7mcw";
-  };
-
-  propagatedBuildInputs = [
-    django
-    coreschema
-    itypes
-    uritemplate
-    requests
-  ];
-
-  nativeCheckInputs = [ pytest ];
-  checkPhase = ''
-    cd ./tests
-    pytest
-  '';
-
-  meta = with lib; {
-    description = "Python client library for Core API";
-    homepage = "https://github.com/core-api/python-client";
-    license = licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 27a73c44ae36..50d8d13dfdd6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -124,6 +124,7 @@ mapAliases ({
   command_runner = command-runner; # added 2024-03-06
   CommonMark = commonmark; # added 2023-02-1
   ConfigArgParse = configargparse; # added 2021-03-18
+  coreapi = throw "coreapi was removed because it was deprecated in favor of https://www.openapis.org. Further reading: https://www.django-rest-framework.org/community/3.9-announcement/#whats-next"; # Added 2024-10-21
   coronavirus = throw "coronavirus was removed, because the source is not providing the data anymore."; # added 2023-05-04
   covCore = throw "covCore was renamed to cov-core and subsequently removed since it has ben unmaintained since 2014"; # added 2024-05-20
   cov-core = throw "cov-core has been removed, it was archived and unmaintained since 2014"; # added 2024-05-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62a1df04f4d3..5151267fe6e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2608,8 +2608,6 @@ self: super: with self; {
 
   coordinates = callPackage ../development/python-modules/coordinates { };
 
-  coreapi = callPackage ../development/python-modules/coreapi { };
-
   coredis = callPackage ../development/python-modules/coredis { };
 
   coreschema = callPackage ../development/python-modules/coreschema { };
