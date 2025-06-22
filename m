From: "Tucker Shea" <tucker@tuckershea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: listen to all ipv6 when enabled
Date: Sun, 22 Jun 2025 03:52:21 +0000
Message-ID: <418904.patch.64304f5692c7@nixpkgs.nixlore.dev>
In-Reply-To: <418904@nixpkgs.nixlore.dev>
References: <418904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418904/commits/64304f5692c729fe90d6bcaf84e1a1f85853e3da
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[::0] misses some IPv6 addresses, seemingly when they don't
end in 0. When this happens, no request from that IP will match
a default listen block, and so the request automatically fails
to match every server. Having no matches, it goes to the default
server: implicitly the first one listed. Therefore, no matter the
requested Host, all requests from that IP will go the the same server.

Instead, use [::] to match every IPv6 address.
---
 nixos/modules/services/web-servers/nginx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index cd4f404a58ee..b9e2a24ce1b9 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -715,7 +715,7 @@ in
           [
             { addr = "10.0.0.12"; proxyProtocol = true; ssl = true; }
             { addr = "0.0.0.0"; }
-            { addr = "[::0]"; }
+            { addr = "[::]"; }
           ]
         '';
         description = ''
@@ -727,8 +727,8 @@ in
 
       defaultListenAddresses = mkOption {
         type = types.listOf types.str;
-        default = [ "0.0.0.0" ] ++ optional enableIPv6 "[::0]";
-        defaultText = literalExpression ''[ "0.0.0.0" ] ++ lib.optional config.networking.enableIPv6 "[::0]"'';
+        default = [ "0.0.0.0" ] ++ optional enableIPv6 "[::]";
+        defaultText = literalExpression ''[ "0.0.0.0" ] ++ lib.optional config.networking.enableIPv6 "[::]"'';
         example = literalExpression ''[ "10.0.0.12" "[2002:a00:1::]" ]'';
         description = ''
           If vhosts do not specify listenAddresses, use these addresses by default.
