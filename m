From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/56] nixos/networking.wireless: fmt
Date: Tue, 27 Aug 2024 19:58:53 +0000
Message-ID: <337780.patch.7263275ea689@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/7263275ea6894a9eb93d576f5ead1034d7d625e2
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wpa_supplicant.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index f7eca9c0eda5..410a43a3ab91 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -31,7 +31,8 @@ let
     };
 
   # Creates a WPA2 fallback network
-  mkWPA2Fallback = opts: opts // { authProtocols = lib.subtractLists wpa3Protocols opts.authProtocols; };
+  mkWPA2Fallback =
+    opts: opts // { authProtocols = lib.subtractLists wpa3Protocols opts.authProtocols; };
 
   # Networks attrset as a list
   networkList = lib.mapAttrsToList (ssid: opts: opts // { inherit ssid; }) cfg.networks;
@@ -113,7 +114,8 @@ let
           "-c ${configFile}";
     in
     {
-      description = "WPA Supplicant instance" + lib.optionalString (iface != null) " for interface ${iface}";
+      description =
+        "WPA Supplicant instance" + lib.optionalString (iface != null) " for interface ${iface}";
 
       after = deviceUnit;
       before = [ "network.target" ];
