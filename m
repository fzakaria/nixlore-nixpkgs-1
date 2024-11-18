From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dockerTools.streamLayeredImage: fix with structuredAttrs
Date: Mon, 18 Nov 2024 18:52:05 +0000
Message-ID: <357053.patch.b88f5151351e@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053/commits/b88f5151351e7a0a95d219580c3695539abd234b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building with structuredAttrs, two things would happen:
- sourcing stdenv would fail, because $stdenv is not set.
- the error is swallowed because bash is called without -e.

Thus, the build appears to be successful at first, but could fail later
when anything depends on a sourced stdenv.
---
 pkgs/build-support/docker/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index b03097a49a0c..2e569c15885e 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -980,7 +980,8 @@ rec {
 
             mkdir $out
             ${if enableFakechroot then ''
-              proot -r $PWD/old_out ${bind-paths} --pwd=/ fakeroot bash -c '
+              proot -r $PWD/old_out ${bind-paths} --pwd=/ fakeroot bash -e -c '
+                if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; fi
                 source $stdenv/setup
                 eval "$fakeRootCommands"
                 tar \
@@ -994,7 +995,8 @@ rec {
                   -cf $out/layer.tar .
               '
             '' else ''
-              fakeroot bash -c '
+              fakeroot bash -e -c '
+                if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; fi
                 source $stdenv/setup
                 cd old_out
                 eval "$fakeRootCommands"
