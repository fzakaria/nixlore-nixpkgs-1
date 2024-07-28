From: "figboy9" <figboy9@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixos/veilid: add a description of options
Date: Sun, 28 Jul 2024 05:48:31 +0000
Message-ID: <330585.patch.a01561ab26fd@nixpkgs.nixlore.dev>
In-Reply-To: <330585@nixpkgs.nixlore.dev>
References: <330585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330585/commits/a01561ab26fd18602577f5d5d38a40b36929eb06
X-GitHub-Login: figboy9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/veilid.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/veilid.nix b/nixos/modules/services/networking/veilid.nix
index 90f2e2556ae2..82e242144311 100644
--- a/nixos/modules/services/networking/veilid.nix
+++ b/nixos/modules/services/networking/veilid.nix
@@ -93,6 +93,7 @@ in {
             ipc_directory = mkOption {
               type = types.str;
               default = "${dataDir}/ipc";
+              description = "IPC directory where file sockets are stored.";
             };
           };
           logging = {
@@ -196,6 +197,8 @@ in {
                 node_id = lib.mkOption {
                   type = lib.types.nullOr lib.types.str;
                   default = null;
+                  description =
+                    "Base64-encoded public key for the node, used as the node's ID.";
                 };
               };
               dht = {
