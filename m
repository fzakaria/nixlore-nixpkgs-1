From: "Nano Twerpus" <nanotwerp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/rl-2411: add documentation for building `caddy` with plugins
Date: Fri, 07 Jun 2024 01:37:07 +0000
Message-ID: <317881.patch.a22412f03017@nixpkgs.nixlore.dev>
In-Reply-To: <317881@nixpkgs.nixlore.dev>
References: <317881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317881/commits/a22412f03017881019a1e129c885c87e4d780f96
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 4aaec6406458..aac4bae63c9c 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -294,6 +294,33 @@
 - `nix.channel.enable = false` no longer implies `nix.settings.nix-path = []`.
   Since Nix 2.13, a `nix-path` set in `nix.conf` cannot be overriden by the `NIX_PATH` configuration variable.
 
+- Caddy can now be built with Caddy modules (plugins) by using `caddy.withPlugins`, a `passthru` function that accepts a list of attribute sets as a parameter.
+  The `caddyModules` argument represents a list of Caddy modules, with each Caddy module being an attribute set. The valid attributes for a Caddy module are `repo` and `version`.
+  `vendorHash` represents the `vendorHash` of the added dependencies of Caddy modules. The package name of the resulting output of the `caddy.withPlugins` function is `caddy-with-plugins`.
+
+  Example:
+  ```
+  services.caddy = {
+    enable = true;
+    package = pkgs.caddy.withPlugins {
+      caddyModules = [
+        { repo = "github.com/corazawaf/coraza-caddy/v2"; version = "v2.0.0-rc.3"; }
+        { repo = "github.com/caddyserver/cache-handler"; version = "v0.9.0"; }
+        { repo = "github.com/mholt/caddy-ratelimit"; version = "2dc0d586f0b87e983757c403bc0929ddeb84a537"; }
+      ];
+      vendorHash = "<SHA256 hash>";
+    };
+  };
+  ```
+
+  To get the necessary SHA256 hash of the vendored dependencies, set `vendorHash = "";` or
+  simply don't set its value at all (as `vendorHash` defaults to the value of `lib.fakeHash`).
+  The first build will fail, but it will produce the correct `vendorHash` in the error message.
+  Setting `vendorHash = ""` (or unsetting `vendorHash`) is also important when the configuration
+  of your plugins change (for example, changing the value of `version`). If you keep the `vendorHash`
+  with the same value that worked for a previous compilation of `caddy-with-plugins`, the old version that
+  does not reflect your new plugin changes will be used instead.
+
 ## Detailed migration information {#sec-release-24.11-migration}
 
 ### `sound` options removal {#sec-release-24.11-migration-sound}
