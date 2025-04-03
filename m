From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] nixos/tests/home-assistant: update for 2025.4.0
Date: Thu, 03 Apr 2025 21:35:11 +0000
Message-ID: <395862.patch.c829a6d7ce86@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/c829a6d7ce86284ca4eb6282c081766bc04598f3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the shelly component, as it now has a dependency on a bluetooth
setup, which is not easy to provide in the test environment. Enabling
`hardware.bluetooth.enable` is insufficient.

Turn up the loglevel to `debug`, so we can still see which integrations
get set up. This is used for for checking whether all our ways of setting
up integrations still work.
---
 nixos/tests/home-assistant.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
index 0420eb86d5e8..ce2cf17fab56 100644
--- a/nixos/tests/home-assistant.nix
+++ b/nixos/tests/home-assistant.nix
@@ -85,7 +85,6 @@ in
 
           # include some popular integrations, that absolutely shouldn't break
           knx = { };
-          shelly = { };
           zha = { };
 
           # set up a wake-on-lan switch to test capset capability required
@@ -108,7 +107,7 @@ in
 
           # https://www.home-assistant.io/integrations/logger/
           logger = {
-            default = "info";
+            default = "debug";
           };
         };
 
