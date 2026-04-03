From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] nixos/modules/contracts: init
Date: Fri, 03 Apr 2026 16:53:38 +0000
Message-ID: <506343.patch.425822c7bae1@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/425822c7bae1569f4478e9f210aca46d843c9422
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the NixOS contracts wrapper module that imports the generic
`lib.contract.module` and seeds `config.contractDefinitions` with
`lib.contracts`, making all nixpkgs contract types available in NixOS
alongside user-defined types.

Assisted-by: Claude:claude-sonnet-4-6
---
 nixos/doc/manual/redirects.json      |  3 +++
 nixos/modules/contracts/contracts.md |  5 ++++
 nixos/modules/contracts/default.nix  | 34 ++++++++++++++++++++++++++++
 nixos/modules/module-list.nix        |  1 +
 4 files changed, 43 insertions(+)
 create mode 100644 nixos/modules/contracts/contracts.md
 create mode 100644 nixos/modules/contracts/default.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index fa6f1989ba71..9fdaa26c6171 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -2847,5 +2847,8 @@
   ],
   "sec-release-13.10": [
     "release-notes.html#sec-release-13.10"
+  ],
+  "module-contracts": [
+    "index.html#module-contracts"
   ]
 }
diff --git a/nixos/modules/contracts/contracts.md b/nixos/modules/contracts/contracts.md
new file mode 100644
index 000000000000..c7201da42938
--- /dev/null
+++ b/nixos/modules/contracts/contracts.md
@@ -0,0 +1,5 @@
+# Contracts {#module-contracts}
+
+The contracts wrapper exposes `config.contracts.<type>` and `config.contractDefinitions` to NixOS, seeded with the contract types defined in `lib.contracts`. Through these options, services declare typed `request`/`result` interfaces and providers register implementations, decoupling consumers from any particular implementation.
+
+For motivation, the consumer/provider patterns, provider selection, chaining, cross-node usage, and how to add a new contract type, see the [Contracts](#contracts) chapter in *Development*.
diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
new file mode 100644
index 000000000000..be6deb21bcab
--- /dev/null
+++ b/nixos/modules/contracts/default.nix
@@ -0,0 +1,34 @@
+# NixOS contracts wrapper - imports the generic contracts module and seeds
+# nixpkgs-shipped contract types so they appear in `config.contractDefinitions`
+# alongside any user-defined types.
+#
+# `lib.contracts` are also used as a fallback directly in `contracts` option
+# generation (see `lib/contracts/module.nix`), making this module safe for
+# the docs build sandbox.
+#
+# To add contracts support to another module system (home-manager, nix-darwin),
+# create an equivalent module:
+#
+#   { lib, ... }:
+#   {
+#     imports = [ lib.contract.module ];
+#     config.contractDefinitions = lib.mapAttrs (_: contract: {
+#       inherit (contract) meta interface behaviorTest;
+#     }) lib.contracts;
+#   }
+#
+# This gives the system `config.contracts.*` with all nixpkgs contract types.
+# To also support modular services, add a bridge module and a service manager
+# integration; see `nixos/modules/system/service/` for the NixOS reference.
+{ lib, ... }:
+{
+  imports = [ lib.contract.module ];
+  meta.doc = ./contracts.md;
+  # Seed nixpkgs-shipped contract types so they appear in `config.contractDefinitions`
+  # alongside any user-defined types.
+  # Only settable fields are listed here; `_mkProviderType` and `_mkContract` are
+  # `readOnly` options whose defaults must not be overridden from config.
+  config.contractDefinitions = lib.mapAttrs (_: contract: {
+    inherit (contract) meta interface behaviorTest;
+  }) lib.contracts;
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4802fe4cbf3a..09e92eea85ed 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -48,6 +48,7 @@
   ./config/xdg/sounds.nix
   ./config/xdg/terminal-exec.nix
   ./config/zram.nix
+  ./contracts/default.nix
   ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
   ./hardware/all-hardware.nix
