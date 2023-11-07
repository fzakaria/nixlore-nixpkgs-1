From: "David Baynard" <git@baynard.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/caddy: optional formatting of Caddyfile
Date: Tue, 07 Nov 2023 21:13:53 +0000
Message-ID: <266145.patch.d3bfa162ca93@nixpkgs.nixlore.dev>
In-Reply-To: <266145@nixpkgs.nixlore.dev>
References: <266145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266145/commits/d3bfa162ca934948ded91bf1b1bf7d28ace050d2
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in
https://github.com/caddyserver/caddy/issues/5930#issuecomment-1797709061,
`caddy fmt` doesn’t handle heredocs. The existing module always runs
`caddy fmt` on native builds, and thus for a configuration containing a
heredoc, the service fails at runtime.

This change is simple, and backwards compatible. Alternatives I
considered include only using the output of `caddy fmt` if `caddy adapt`
also succeeds, removing the formatting and adding an option defaulting to false.
Adding an option that defaults to true allows users to disable `caddy fmt`
for other reasons, thoguh.
---
 .../doc/manual/release-notes/rl-2311.section.md |  2 ++
 .../services/web-servers/caddy/default.nix      | 17 ++++++++++++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 22bc4c31618e..7969197dc97c 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -511,6 +511,8 @@ The module update takes care of the new config syntax and the data itself (user
 
 - `services.bitcoind` now properly respects the `enable` option.
 
+- The Caddy module gained a new option named `services.caddy.formatCaddyfile` which is enabled by default, to match existing behaviour. When disabled, `caddy fmt` will no longer run on the generated caddyfile. This is useful where the caddyfile is not supported by `caddy fmt`, for example [for heredocs](https://github.com/caddyserver/caddy/issues/5930).
+
 ## Nixpkgs internals {#sec-release-23.11-nixpkgs-internals}
 
 - The use of `sourceRoot = "source";`, `sourceRoot = "source/subdir";`, and similar lines in package derivations using the default `unpackPhase` is deprecated as it requires `unpackPhase` to always produce a directory named "source". Use `sourceRoot = src.name`, `sourceRoot = "${src.name}/subdir";`, or `setSourceRoot = "sourceRoot=$(echo */subdir)";` or similar instead.
diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index ce74e243a181..8795b5166175 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -45,7 +45,8 @@ let
           caddy fmt --overwrite $out/Caddyfile
         '';
       in
-      "${if pkgs.stdenv.buildPlatform == pkgs.stdenv.hostPlatform then Caddyfile-formatted else Caddyfile}/Caddyfile";
+      "${if cfg.formatCaddyfile && pkgs.stdenv.buildPlatform == pkgs.stdenv.hostPlatform
+         then Caddyfile-formatted else Caddyfile}/Caddyfile";
 
   etcConfigFile = "caddy/caddy_config";
 
@@ -149,6 +150,20 @@ in
       '';
     };
 
+    formatCaddyfile = mkOption {
+      default = true;
+      type = types.bool;
+      description = lib.mdDoc ''
+        Format the generated caddyfile using `caddy fmt` if `caddy` is available
+        (i.e. if buildPlatform = hostPlatform) (defaults to true to match behaviour
+        in earlier versions of this module).
+
+        Caddy fmt does not handle all valid Caddyfiles. For example, see
+        <https://github.com/caddyserver/caddy/issues/5930> for the lack of heredoc
+        support.
+      '';
+    };
+
     configFile = mkOption {
       type = types.path;
       default = configFile;
