From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/nginx: more HSTS option changes from review
Date: Mon, 21 Oct 2024 18:30:14 +0000
Message-ID: <350302.patch.75247ca2d894@nixpkgs.nixlore.dev>
In-Reply-To: <350302@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302/commits/75247ca2d8949842dd73be557e70637a24362834
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- seconds can't be negative
- tweak wording + fix whitespace errors in docs
---
 .../web-servers/nginx/vhost-options.nix        | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 15323cff19e8..b2751c766d51 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -264,13 +264,14 @@ with lib;
       };
 
       seconds = mkOption {
-        type = types.int;
+        type = types.ints.unsigned;
         default = 63072000;
         description = ''
-          This is how long the browser is instructed to retain the HSTS setting in seconds.
-          2 years (63072000 seconds) is recommended, but if you're introducing HSTS for the first time on an
-          existing site you may want to ramp up the value gradually, or set it to
-          0 to tell clients to drop their HSTS config for this domain.
+          This is how long the browser is instructed to retain the HSTS setting
+          in seconds. 2 years (63072000 seconds) is recommended, but if you're
+          introducing HSTS for the first time on an existing site you may want
+          to ramp up the value gradually, or set it to 0 to tell clients to drop
+          their HSTS config for this domain.
         '';
       };
 
@@ -278,9 +279,10 @@ with lib;
         type = types.bool;
         default = false;
         description = ''
-          Also specify the `includeSubdomains` directive, so that e.g. if the virtual host is `https://www.example.com` it
-          also sets the HSTS policy for `https://sub.www.example.com`
-          
+          Also specify the `includeSubdomains` directive in the HSTS header, so
+          that e.g. if the virtual host is `https://www.example.com` it also
+          sets the HSTS policy for `https://sub.www.example.com`.
+
           ::: {.note}
           "Sibling" domains like https://mail.example.com are not affected.
           :::
