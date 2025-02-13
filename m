From: "hot burger" <33610620+hotburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/conduwuit: block mistakenly allowed syscalls
Date: Thu, 13 Feb 2025 02:44:54 +0000
Message-ID: <381630.patch.de8b060c2c52@nixpkgs.nixlore.dev>
In-Reply-To: <381630@nixpkgs.nixlore.dev>
References: <381630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381630/commits/de8b060c2c522026298808b490eb49c9cbb12c33
X-GitHub-Login: alliumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copied directly from the upstream service file instead of doing any unnecessary translating.
---
 nixos/modules/services/matrix/conduwuit.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
index e887c55f42e6..b4d9fdd1c95e 100644
--- a/nixos/modules/services/matrix/conduwuit.nix
+++ b/nixos/modules/services/matrix/conduwuit.nix
@@ -246,22 +246,8 @@ in
         RestrictRealtime = true;
         SystemCallArchitectures = "native";
         SystemCallFilter = [
-          "@system-service"
-          "@resources"
-          "~@clock"
-          "@debug"
-          "@module"
-          "@mount"
-          "@reboot"
-          "@swap"
-          "@cpu-emulation"
-          "@obsolete"
-          "@timer"
-          "@chown"
-          "@setuid"
-          "@privileged"
-          "@keyring"
-          "@ipc"
+          "@system-service @resources"
+          "~@clock @debug @module @mount @reboot @swap @cpu-emulation @obsolete @timer @chown @setuid @privileged @keyring @ipc"
         ];
         SystemCallErrorNumber = "EPERM";
 
