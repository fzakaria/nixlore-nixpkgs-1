From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/nginx: HSTS includeSubdomains default false
Date: Mon, 21 Oct 2024 18:30:12 +0000
Message-ID: <350302.patch.7219a8c2dcdf@nixpkgs.nixlore.dev>
In-Reply-To: <350302@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302/commits/7219a8c2dcdfabd36209387cefbb83bc99b19a7d
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For more-or-less the same reasons that HSTS defaults false: accidentally
enabling it when you didn't intend to can be really annoying.
---
 nixos/modules/services/web-servers/nginx/vhost-options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 1bad9a1f84d9..3e929782abcf 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -278,7 +278,7 @@ with lib;
 
       includeSubdomains = mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         description = ''
           If HTTP Strict Transport Security (HSTS) is enabled by
           `strictTransportSecurity.enable`, also specify the `includeSubdomains`
