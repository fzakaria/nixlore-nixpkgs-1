From: "Samuel Martineau" <samuel@smartineau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/virtualisation/nixos-containers: remove unnecessary null checks
Date: Tue, 24 Oct 2023 20:08:12 +0000
Message-ID: <263222.patch.25d6fc1a8014@nixpkgs.nixlore.dev>
In-Reply-To: <263222@nixpkgs.nixlore.dev>
References: <263222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263222/commits/25d6fc1a8014318188b3a59cdeb1380e06097edd
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index be4067042a59..70a38b82d5b4 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -170,10 +170,10 @@ let
         --setenv HOST_PORT="$HOST_PORT" \
         --setenv PATH="$PATH" \
         ${optionalString cfg.ephemeral "--ephemeral"} \
-        ${optionalString (cfg.additionalCapabilities != null && cfg.additionalCapabilities != [])
+        ${optionalString (cfg.additionalCapabilities != [])
           ''--capability="${concatStringsSep "," cfg.additionalCapabilities}"''
         } \
-        ${optionalString (cfg.tmpfs != null && cfg.tmpfs != [])
+        ${optionalString (cfg.tmpfs != [])
           ''--tmpfs=${concatStringsSep " --tmpfs=" cfg.tmpfs}''
         } \
         ${containerInit cfg} "''${SYSTEM_PATH:-/nix/var/nix/profiles/system}/init"
@@ -444,7 +444,7 @@ let
       hostAddress6 = null;
       localAddress = null;
       localAddress6 = null;
-      tmpfs = null;
+      tmpfs = [];
     };
 
 in
