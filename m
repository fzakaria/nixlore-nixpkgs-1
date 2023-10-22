From: "Vika" <vika@fireburn.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-containers: allow customizing `--link-journal` option
Date: Sun, 22 Oct 2023 15:48:14 +0000
Message-ID: <262765.patch.0dc8e8ed8332@nixpkgs.nixlore.dev>
In-Reply-To: <262765@nixpkgs.nixlore.dev>
References: <262765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262765/commits/0dc8e8ed83323e7b415bbe37025741947f16e84a
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-nspawn`'s `--link-journal` option allows storing journal on
the host or on the guest. Previously it was hardcoded to store the
container journal on the guest and symlink it to the host's
`/var/log`. However, for ephemeral containers it becomes impossible to
read the logs, and for systems using some sort of impersistence
mechanism it is impossible to store logs without persisting them using
`bindMounts`, which is essentially what `--link-journal={try-,}host`
does.

Allowing to customize this option brings the ability to persist logs
for ephemeral containers.
---
 nixos/modules/virtualisation/nixos-containers.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index aa85665af695..d8525eca67d9 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -160,7 +160,9 @@ let
         --bind-ro=/nix/var/nix/daemon-socket \
         --bind="/nix/var/nix/profiles/per-container/$INSTANCE:/nix/var/nix/profiles" \
         --bind="/nix/var/nix/gcroots/per-container/$INSTANCE:/nix/var/nix/gcroots" \
-        ${optionalString (!cfg.ephemeral) "--link-journal=try-guest"} \
+        ${optionalString (!(cfg.ephemeral && (elem cfg.linkJournal ["try-guest" "guest"])))
+          "--link-journal=${cfg.linkJournal}"
+        } \
         --setenv PRIVATE_NETWORK="$PRIVATE_NETWORK" \
         --setenv HOST_BRIDGE="$HOST_BRIDGE" \
         --setenv HOST_ADDRESS="$HOST_ADDRESS" \
@@ -438,6 +440,7 @@ let
       extraVeths = {};
       additionalCapabilities = [];
       ephemeral = false;
+      linkJournal = "try-guest";
       timeoutStartSec = "1min";
       allowedDevices = [];
       hostAddress = null;
@@ -589,6 +592,16 @@ in
               '';
             };
 
+            linkJournal = mkOption {
+              type = types.enum ["no" "auto" "guest" "host" "try-guest" "try-host"];
+              default = "try-guest";
+              description = lib.mdDoc ''
+                Whether (and how) to link the container's journal with the host.
+
+                See {manpage}`systemd-nspawn(1)` man page for details.
+              '';
+            };
+
             enableTun = mkOption {
               type = types.bool;
               default = false;
