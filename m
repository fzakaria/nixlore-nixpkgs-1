From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] NixOS services.captive-browser.dhcp-dns: add default to doc
Date: Sun, 18 Aug 2024 17:08:01 +0000
Message-ID: <335643.patch.4a2cb3be3b70@nixpkgs.nixlore.dev>
In-Reply-To: <335643@nixpkgs.nixlore.dev>
References: <335643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335643/commits/4a2cb3be3b705a740ca514b2407192e8ed829f7a
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/captive-browser.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/captive-browser.nix b/nixos/modules/programs/captive-browser.nix
index 8f0aa2fe1e6a..88a8ff953b56 100644
--- a/nixos/modules/programs/captive-browser.nix
+++ b/nixos/modules/programs/captive-browser.nix
@@ -84,6 +84,7 @@ in
           DNS server address. The first match of an IPv4 regex is used.
           IPv4 only, because let's be real, it's a captive portal.
         '';
+        defaultText = "(if configured, asks NetworkManager, dhcpd, systemd-networkd; uses udhcpc otherwise)";
       };
 
       socks5-addr = mkOption {
@@ -114,6 +115,7 @@ in
       captive-browser-configured
     ];
 
+    # documented as default above
     programs.captive-browser.dhcp-dns =
       let
         iface = prefixes:
