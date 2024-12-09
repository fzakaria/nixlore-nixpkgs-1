From: "Sebastian Sinnlos" <sinnlos@sinnlosinc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ddclient: update defaults for usev4/6
Date: Mon, 09 Dec 2024 21:56:06 +0000
Message-ID: <363740.patch.4a8c4f395f71@nixpkgs.nixlore.dev>
In-Reply-To: <363740@nixpkgs.nixlore.dev>
References: <363740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363740/commits/4a8c4f395f717d1898ca98957b97324dd9d8fd80
X-GitHub-Login: s-sinnlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set to future upstream [default](https://github.com/ddclient/ddclient/commit/5b104ad116c023c3760129cab6e141f04f72b406) as current defaults are broken because the
endpoints of dyndns.com only serve http. See [ddclient issue 597](https://github.com/ddclient/ddclient/issues/597)
---
 nixos/modules/services/networking/ddclient.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
index 90a3993df686..bd78d6eef128 100644
--- a/nixos/modules/services/networking/ddclient.nix
+++ b/nixos/modules/services/networking/ddclient.nix
@@ -167,14 +167,14 @@ in
         '';
       };
       usev4 = lib.mkOption {
-        default = "webv4, webv4=checkip.dyndns.com/, webv4-skip='Current IP Address: '";
+        default = "webv4, webv4=ipify-ipv4";
         type = str;
         description = ''
           Method to determine the IPv4 address to send to the dynamic DNS provider. Only used if `use` is not set.
         '';
       };
       usev6 = lib.mkOption {
-        default = "webv6, webv6=checkipv6.dyndns.com/, webv6-skip='Current IP Address: '";
+        default = "webv6, webv6=ipify-ipv6";
         type = str;
         description = ''
           Method to determine the IPv6 address to send to the dynamic DNS provider. Only used if `use` is not set.
