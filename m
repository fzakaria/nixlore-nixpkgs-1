From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/openssh: Add freeform settings
Date: Fri, 31 May 2024 10:07:22 +0000
Message-ID: <316111.patch.dc5e4096145e@nixpkgs.nixlore.dev>
In-Reply-To: <316111@nixpkgs.nixlore.dev>
References: <316111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316111/commits/dc5e4096145ec00a1767286d006c7b40e8f69221
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  3 +
 nixos/modules/programs/ssh.nix                | 98 +++++++++++++++++++
 2 files changed, 101 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 889d39974932..eb241201d309 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -85,6 +85,9 @@
   not the `hare` package, should be added to `nativeBuildInputs` when building
   Hare programs.
 
+- The SSH client (`programs.ssh`) now has settings options to avoid use of `extraConfig`, named
+  [`programs.ssh.hostSettings`](#opt-programs.ssh.hostSettings) and [`programs.ssh.matchSettings`](#opt-programs.ssh.matchSettings).
+
 - To facilitate dependency injection, the `imgui` package now builds a static archive using vcpkg' CMake rules.
   The derivation now installs "impl" headers selectively instead of by a wildcard.
   Use `imgui.src` if you just want to access the unpacked sources.
diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index 0692dd46f7d0..ade0fa3c2def 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -26,6 +26,75 @@ let
   knownHostsFiles = [ "/etc/ssh/ssh_known_hosts" ]
     ++ builtins.map pkgs.copyPathToStore cfg.knownHostsFiles;
 
+
+  settingsNameValueType = with lib.types; submodule {
+    freeformType = lazyAttrsOf (nullOr (oneOf [ singleLineStr int bool (listOf singleLineStr) ]));
+
+    options = {
+      priority = lib.mkOption {
+        description = ''
+          Order of this Host/Match block in relation to the others in the same type.
+          The semantics are the same as with `lib.mkOrder`. Smaller values have
+          a greater priority.
+        '';
+        type = lib.types.int;
+        default = 1000;
+      };
+    };
+  };
+
+  commaSeparatedSettings = [
+    "CASignatureAlgorithms"
+    "Ciphers"
+    "HostKeyAlgorithms"
+    "HostbasedAcceptedAlgorithms"
+    "KexAlgorithms"
+    "MACs"
+    "PreferredAuthentications"
+    "ProxyJump"
+    "PubkeyAcceptedKeyTypes"
+  ];
+  spaceSeparatedSettings = [
+    "DynamicForward"
+    "GlobalKnownHostsFile"
+    "IPQoS"
+    "LocalForward"
+    "RemoteForward"
+    "UserKnownHostsFile"
+    "CanonicalDomains"
+    "CanonicalizePermittedCNAMEs"
+    "SendEnv"
+    "SetEnv"
+    "IdentityFile"
+    "Include"
+    "LogVerbose"
+    "PermitRemoteOpen"
+    "RevokedHostKeys"
+  ];
+
+  # Renders a single value for openssh `ssh_config` with key and value and indented by 2 spaces.
+  renderSingleValue = settingName: settingValue: "  ${settingName} " +
+    (if lib.isInt settingValue then toString settingValue
+    else if lib.isString settingValue then settingValue
+    else if lib.isBool settingValue && settingValue then "yes"
+    else if lib.isBool settingValue && !settingValue then "no"
+    else if lib.isList settingValue && builtins.elem settingName commaSeparatedSettings then builtins.concatStringsSep "," settingValue
+    else if lib.isList settingValue && builtins.elem settingName spaceSeparatedSettings then builtins.concatStringsSep " " settingValue
+    else if lib.isList settingValue then throw "list value for unknown key ${settingName}: ${(lib.generators.toPretty {}) settingValue}"
+    else throw "unsupported value for key `${settingName}`: ${(lib.generators.toPretty {}) settingValue}")
+  ;
+
+  # Renders a single block for `ssh_config`
+  buildSettingsBlock = blockType: blockName: blockSettings: "${blockType} ${blockName}\n" +
+    lib.concatStringsSep "\n"
+      (lib.mapAttrsToList renderSingleValue (lib.filterAttrs (n: v: n != "_module" && v != null) blockSettings));
+  orderableBlocks = blockName: blockSettings: {
+    inherit blockName;
+    inherit (blockSettings) priority;
+    blockSettings = builtins.removeAttrs blockSettings [ "priority" ];
+  };
+  renderSettingsBlocks = blockType: settingsBlock: lib.concatStringsSep "\n\n" (map (block: buildSettingsBlock blockType block.blockName block.blockSettings) (lib.sortProperties (lib.mapAttrsToList orderableBlocks settingsBlock)));
+
 in
 {
   ###### interface
@@ -89,6 +158,29 @@ in
         '';
       };
 
+      hostSettings = lib.mkOption {
+        type = lib.types.attrsOf settingsNameValueType;
+        description = "Restricts declarations to be only for those hosts that match one of the patterns given.";
+        example = {
+          "myhost.com" = {
+            User = "root";
+            Port = 23;
+          };
+        };
+        default = {};
+      };
+
+      matchSettings = lib.mkOption {
+        type = lib.types.attrsOf settingsNameValueType;
+        description = "Restricts declarations to be used only when the conditions are satisifed.";
+        example = {
+          "User root" = {
+            PasswordAuthentication = false;
+          };
+        };
+        default = {};
+      };
+
       extraConfig = lib.mkOption {
         type = lib.types.lines;
         default = "";
@@ -291,6 +383,12 @@ in
         # Custom options from `extraConfig`, to override generated options
         ${cfg.extraConfig}
 
+        # Generated from the host settings of the OpenSSH module
+        ${renderSettingsBlocks "Host" cfg.hostSettings}
+
+        # Generated from the match settings of the OpenSSH module
+        ${renderSettingsBlocks "Match" cfg.matchSettings}
+
         # Generated options from other settings
         Host *
         AddressFamily ${if config.networking.enableIPv6 then "any" else "inet"}
