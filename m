From: "Hans Christian Schmitz" <git@hcsch.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: add breaking change in PipeWire/WirePlumber configuration
Date: Mon, 04 Mar 2024 13:43:08 +0000
Message-ID: <293248.patch.13b93f37bba4@nixpkgs.nixlore.dev>
In-Reply-To: <293248@nixpkgs.nixlore.dev>
References: <293248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293248/commits/13b93f37bba4351c2cdc1fb2b6ae786ae65c1da0
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document the breaking change caused by #282377. Assertions for better
error messages for this breaking change were added in #291946. #292115
will add a better migration path for WirePlumber by adding `extraConfig`
style options that previously did not exist for WirePlumber.
---
 nixos/doc/manual/release-notes/rl-2405.section.md | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index a8c735aefecc..04ec0a96f1ad 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -289,6 +289,15 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
   - The `erlang_node_short_name`, `erlang_node_name`, `port` and `options` configuration parameters are gone, and have been replaced with an `environment` parameter.
     Use the appropriate [environment variables](https://hexdocs.pm/livebook/readme.html#environment-variables) inside `environment` to configure the service instead.
 
+- Configuring PipeWire and WirePlumber via `environment.etc` is no longer supported due to limitations of `environment.etc` and how `services.pipewire.configPackages` and `services.pipewire.wireplumber.configPackages` were implemented .
+  - PipeWire configuration should now use `services.pipewire.extraConfig`. Packages providing configuration files can now be specified in `services.pipewire.configPackages`.
+  - WirePlumber is only configurable via `services.pipewire.wireplumber.configPackages` until [#292115](https://github.com/NixOS/nixpkgs/pull/292115) lands. For example, to replace a config file `/etc/wireplumber/main.lua.d/41-set-celluloid-default-volume.lua` please use
+    ```nix
+    pkgs.writeTextDir "share/wireplumber/main.lua.d/41-set-celluloid-default-volume.lua" ''
+      -- Your config file contents here
+    ''
+    ```
+
 ## Other Notable Changes {#sec-release-24.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
