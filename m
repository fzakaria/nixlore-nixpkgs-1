From: "Louis Opter" <louis@opter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Golang: add support for the `gcflags` attribute
Date: Fri, 29 Dec 2023 20:49:51 +0000
Message-ID: <277609.patch.8d22588d76a5@nixpkgs.nixlore.dev>
In-Reply-To: <277609@nixpkgs.nixlore.dev>
References: <277609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277609/commits/8d22588d76a5dfc02533aa6420dd5b7cc56ecb28
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to disable optimizations and produce binaries that can
be debugged with delve, e.g.:

    pkgs.caddy.overrideAttrs (final: prev: {
      # upstream ldflags have "-s" "-w" and we don't want that:
      ldflags = [ "-X "github.com/caddyserver/caddy/v2.CustomVersion=${prev.version}" ];
      gcflags = [ "all=-N -l" ];
      dontStrip = true;
      dontFixup = true;
    });
---
 pkgs/build-support/go/module.nix  | 1 +
 pkgs/build-support/go/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index d0fd8928c91a..0aee244230e1 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -201,6 +201,7 @@ let
         flags+=($buildFlags "''${buildFlagsArray[@]}")
         flags+=(''${tags:+-tags=''${tags// /,}})
         flags+=(''${ldflags:+-ldflags="$ldflags"})
+        flags+=(''${gcflags:+-gcflags="$gcflags"})
         flags+=("-p" "$NIX_BUILD_CORES")
 
         if [ "$cmd" = "test" ]; then
diff --git a/pkgs/build-support/go/package.nix b/pkgs/build-support/go/package.nix
index 7e099b76f0b7..b696438496c7 100644
--- a/pkgs/build-support/go/package.nix
+++ b/pkgs/build-support/go/package.nix
@@ -166,6 +166,7 @@ let
         flags+=($buildFlags "''${buildFlagsArray[@]}")
         flags+=(''${tags:+-tags=''${tags// /,}})
         flags+=(''${ldflags:+-ldflags="$ldflags"})
+        flags+=(''${gcflags:+-gcflags="$gcflags"})
         flags+=("-p" "$NIX_BUILD_CORES")
 
         if [ "$cmd" = "test" ]; then
