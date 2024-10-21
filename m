From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/nginx: more concise HSTS option descriptions
Date: Mon, 21 Oct 2024 18:30:13 +0000
Message-ID: <350302.patch.525d13fcc619@nixpkgs.nixlore.dev>
In-Reply-To: <350302@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302/commits/525d13fcc619ce99fff8316aa69b92ef7fc4d5fd
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../web-servers/nginx/vhost-options.nix       | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 3e929782abcf..15323cff19e8 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -267,10 +267,8 @@ with lib;
         type = types.int;
         default = 63072000;
         description = ''
-          If HTTP Strict Transport Security (HSTS) is enabled by
-          `strictTransportSecurity.enable`, this is how long the browser is
-          instructed to retain the setting, in seconds. 2 years (63072000 seconds)
-          is recommended, but if you're introducing HSTS for the first time on an
+          This is how long the browser is instructed to retain the HSTS setting in seconds.
+          2 years (63072000 seconds) is recommended, but if you're introducing HSTS for the first time on an
           existing site you may want to ramp up the value gradually, or set it to
           0 to tell clients to drop their HSTS config for this domain.
         '';
@@ -280,12 +278,12 @@ with lib;
         type = types.bool;
         default = false;
         description = ''
-          If HTTP Strict Transport Security (HSTS) is enabled by
-          `strictTransportSecurity.enable`, also specify the `includeSubdomains`
-          directive, so that e.g. if the vhost is https://www.website.example it
-          also sets the HSTS policy for https://sub.www.website.example. (Note
-          that "sibling" domains like https://mail.website.example are not
-          affected.)
+          Also specify the `includeSubdomains` directive, so that e.g. if the virtual host is `https://www.example.com` it
+          also sets the HSTS policy for `https://sub.www.example.com`
+          
+          ::: {.note}
+          "Sibling" domains like https://mail.example.com are not affected.
+          :::
         '';
       };
 
@@ -295,9 +293,7 @@ with lib;
         # default
         default = false;
         description = ''
-          If HTTP Strict Transport Security (HSTS) is enabled by
-          `strictTransportSecurity.enable`, also specify the (non-standard, but
-          widely recognised) `preload` directive. This allows submitting your
+          Also specify the `preload` directive. This allows submitting your
           site to https://hstspreload.org/ to be added to the HSTS preload list
           used by all major browsers, so that it is not necessary to visit your
           site even once to enable HSTS.
