From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchtor: init
Date: Sun, 08 Jun 2025 04:38:52 +0000
Message-ID: <414912.patch.41eaa7455ba6@nixpkgs.nixlore.dev>
In-Reply-To: <414912@nixpkgs.nixlore.dev>
References: <414912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414912/commits/41eaa7455ba607a13c9149c42a18c8e6cc27ce09
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/fetchers.chapter.md   | 29 +++++++++++++
 doc/redirects.json                      |  9 ++++
 pkgs/build-support/fetchtor/builder.sh  | 14 +++++++
 pkgs/build-support/fetchtor/default.nix | 55 +++++++++++++++++++++++++
 pkgs/build-support/fetchtor/tests.nix   | 40 ++++++++++++++++++
 pkgs/test/default.nix                   |  1 +
 pkgs/top-level/all-packages.nix         |  2 +
 7 files changed, 150 insertions(+)
 create mode 100644 pkgs/build-support/fetchtor/builder.sh
 create mode 100644 pkgs/build-support/fetchtor/default.nix
 create mode 100644 pkgs/build-support/fetchtor/tests.nix

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 96b85d7b0d4f..6d9f1314178e 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -945,3 +945,32 @@ fetchtorrent {
 - `config`: When using `transmission` as the `backend`, a json configuration can
   be supplied to transmission. Refer to the [upstream documentation](https://github.com/transmission/transmission/blob/main/docs/Editing-Configuration-Files.md) for information on how to configure.
 
+## `fetchtor` {#fetchtor}
+
+`fetchtor` proxies HTTP requests over a temporary Tor process, allowing `.onion` addresses to be accessed. By default, it behaves like `fetchgit`, `fetchzip`, or `fetchurl`, depending on parameters, but the underlying fetcher can be any fetcher that handles the `ALL_PROXY` and `NO_PROXY` environment variables the same way that curl does.
+
+::: {.example #ex-fetchtor}
+# `fetchtor` usage example
+```nix
+{ fetchtor }:
+fetchtor {
+  url = "http://eweiibe6tdjsdprb4px6rqrzzcsi22m4koia44kc5pcjr7nec2rlxyad.onion/tpo/core/tor";
+  rev = "933c5491db00c703d5d8264fdabd5a5b10aff96f";
+  hash = "sha256-o6Wpso8GSlQH39GpH3IXZyrVhdP8pEYFxLDq9a7yHX0=";
+}
+```
+:::
+
+### Parameters {#fetchtor-parameters}
+
+- `fetcher`: The underlying fetcher to use over Tor.
+
+   This defaults to `fetchgit` if a `rev` attribute is specified, `fetchzip` if
+   the `url` attribute looks like an archive, and `fetchurl` otherwise.
+
+- `noTor`: A list of domains not to proxy through Tor. Default: `[ ]`.
+
+   This is useful when using `fetchgit` and there are submodules that are
+   accessible from the clearnet.
+
+All other parameters are passed to `fetcher` as-is.
diff --git a/doc/redirects.json b/doc/redirects.json
index 36f5359d4c07..2f9f331ecdf8 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1573,6 +1573,15 @@
   "requirefile": [
     "index.html#requirefile"
   ],
+  "fetchtor": [
+    "index.html#fetchtor"
+  ],
+  "ex-fetchtor": [
+    "index.html#ex-fetchtor"
+  ],
+  "fetchtor-parameters": [
+    "index.html#fetchtor-parameters"
+  ],
   "fetchtorrent": [
     "index.html#fetchtorrent"
   ],
diff --git a/pkgs/build-support/fetchtor/builder.sh b/pkgs/build-support/fetchtor/builder.sh
new file mode 100644
index 000000000000..8a10516f8f60
--- /dev/null
+++ b/pkgs/build-support/fetchtor/builder.sh
@@ -0,0 +1,14 @@
+torSocket=$NIX_BUILD_TOP/.tor.sock
+torPort=unix:$torSocket
+
+exec {tor_fd}< <(tor --DataDirectory "$NIX_BUILD_TOP/.tor" --SocksPort "$torPort")
+trap "kill '$!'" EXIT
+
+# Wait for Tor to start
+read < <(<&$tor_fd- tee /dev/fd/2 | grep -m 1 -F 'Bootstrapped 100% (done): Done')
+
+export ALL_PROXY="socks5h://localhost$torSocket"
+export http_proxy=$ALL_PROXY # fetchgit insists on this variable even though Git does not
+export NO_PROXY=${noTor// /,}
+
+. "$innerBuilder"
diff --git a/pkgs/build-support/fetchtor/default.nix b/pkgs/build-support/fetchtor/default.nix
new file mode 100644
index 000000000000..9a6616bc3a30
--- /dev/null
+++ b/pkgs/build-support/fetchtor/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchgit,
+  fetchurl,
+  fetchzip,
+  tor,
+}:
+let
+  defaultFetcherFromUrl =
+    url:
+    if
+      lib.hasSuffix ".tar" url
+      || lib.hasSuffix ".tar.bz" url
+      || lib.hasSuffix ".tar.gz" url
+      || lib.hasSuffix ".tar.xz" url
+      || lib.hasSuffix ".tgz" url
+      || lib.hasSuffix ".zip" url
+    then
+      fetchzip
+    else
+      fetchurl;
+in
+{
+  /**
+    The underlying fetcher to use over Tor.
+
+    This defaults to fetchgit if a rev attribute is specified, fetchzip if
+    the URL looks like an archive, and fetchurl otherwise; but in theory you
+    can set it to any fetcher that honors curl's ALL_PROXY and NO_PROXY
+    environment variables.
+  */
+  fetcher ? if args ? rev then fetchgit else defaultFetcherFromUrl (lib.toLower args.url),
+
+  /**
+    A list of domains not to proxy through Tor.
+
+    This is useful when using fetchgit and there are submodules that are
+    accessible from the clearnet.
+  */
+  noTor ? [ ],
+  ...
+}@args:
+
+(fetcher (
+  removeAttrs args [
+    "fetcher"
+    "noTor"
+  ]
+)).overrideAttrs
+  (prevAttrs: {
+    nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ tor ];
+    builder = ./builder.sh;
+    innerBuilder = prevAttrs.builder;
+    inherit noTor;
+  })
diff --git a/pkgs/build-support/fetchtor/tests.nix b/pkgs/build-support/fetchtor/tests.nix
new file mode 100644
index 000000000000..29182112a390
--- /dev/null
+++ b/pkgs/build-support/fetchtor/tests.nix
@@ -0,0 +1,40 @@
+{
+  testers,
+  fetchtor,
+  fetchFromGitLab,
+  ...
+}:
+let
+  domain = "eweiibe6tdjsdprb4px6rqrzzcsi22m4koia44kc5pcjr7nec2rlxyad.onion";
+in
+{
+  viaGit = testers.invalidateFetcherByDrvHash fetchtor {
+    name = "fetchgit-tor-source";
+    url = "http://${domain}/tpo/core/tor";
+    rev = "933c5491db00c703d5d8264fdabd5a5b10aff96f";
+    hash = "sha256-o6Wpso8GSlQH39GpH3IXZyrVhdP8pEYFxLDq9a7yHX0=";
+  };
+
+  viaZip = testers.invalidateFetcherByDrvHash fetchtor {
+    name = "fetchzip-tor-source";
+    url = "http://${domain}/tpo/core/tor/-/archive/933c5491db00c703d5d8264fdabd5a5b10aff96f/tor-933c5491db00c703d5d8264fdabd5a5b10aff96f.zip";
+    hash = "sha256-o6Wpso8GSlQH39GpH3IXZyrVhdP8pEYFxLDq9a7yHX0=";
+  };
+
+  viaFetchUrl = testers.invalidateFetcherByDrvHash fetchtor {
+    name = "fetchurl-tor-source";
+    url = "http://${domain}/tpo/core/tor/-/raw/933c5491db00c703d5d8264fdabd5a5b10aff96f/Cargo.lock";
+    hash = "sha256-oX4WbsscLADgJ5o+czpueyAih7ic0u4lZQs7y1vMA3A=";
+  };
+
+  viaFetchFromGitLab = testers.invalidateFetcherByDrvHash fetchtor {
+    name = "gitlab-tor-source";
+    fetcher = fetchFromGitLab;
+    protocol = "http";
+    inherit domain;
+    owner = "tpo/core";
+    repo = "tor";
+    rev = "933c5491db00c703d5d8264fdabd5a5b10aff96f";
+    hash = "sha256-o6Wpso8GSlQH39GpH3IXZyrVhdP8pEYFxLDq9a7yHX0=";
+  };
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 7804ea23b06e..0632d2cecff7 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -121,6 +121,7 @@ with pkgs;
   compress-drv = callPackage ../build-support/compress-drv/test.nix { };
 
   fetchurl = recurseIntoAttrs (callPackages ../build-support/fetchurl/tests.nix { });
+  fetchtor = recurseIntoAttrs (callPackages ../build-support/fetchtor/tests.nix { });
   fetchtorrent = recurseIntoAttrs (callPackages ../build-support/fetchtorrent/tests.nix { });
   fetchpatch = recurseIntoAttrs (callPackages ../build-support/fetchpatch/tests.nix { });
   fetchpatch2 = recurseIntoAttrs (
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57780cdf596c..797755c73808 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -597,6 +597,8 @@ with pkgs;
 
   fetchs3 = callPackage ../build-support/fetchs3 { };
 
+  fetchtor = callPackage ../build-support/fetchtor { };
+
   fetchtorrent = callPackage ../build-support/fetchtorrent { };
 
   fetchsvn =
