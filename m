From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Fri, 21 Feb 2025 15:23:10 +0000
Message-ID: <383282.rc1965675175@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1965557877@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1965557877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1965675175
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/step-ca.nix b/nixos/tests/step-ca.nix
> @@ -95,10 +140,29 @@ import ./make-test-python.nix ({ pkgs, ... }:
> [...]
> +        # Bad:
> +        # curl: (60) SSL certificate problem: self-signed certificate in certificate chain
> +        # More details here: https://curl.se/docs/sslcerts.html
> +        #
> +        # curl failed to verify the legitimacy of the server and therefore could not
> +        # establish a secure connection to it. To learn more about this situation and
> +        # how to fix it, please visit the webpage mentioned above.
> +        catester.succeed("curl --insecure https://caclienth2o/ | grep \"Welcome to H2O!\"")

> Maybe h2o caches the certs on startup and we need to reload/reatart to get the new ones?

I believe @lassulus is correct about this. Things pass for me locally with this very hacky diff:
```diff
diff --git a/nixos/tests/step-ca.nix b/nixos/tests/step-ca.nix
index 8fa94b60f9bd..a08a18fe3356 100644
--- a/nixos/tests/step-ca.nix
+++ b/nixos/tests/step-ca.nix
@@ -146,23 +146,9 @@ import ./make-test-python.nix (
         catester.wait_until_succeeds("curl https://caclientcaddy/ | grep \"Welcome to Caddy!\"")
 
         caclienth2o.wait_for_unit("acme-finished-caclienth2o.target")
-        # TODO: Certificate Error despite output for lego showing success
-        #
-        # Good:
-        # The server validated our request
-        # acme: Validations succeeded; requesting certificates
-        # Server responded with a certificate.
-        # Finished Renew ACME certificate for caclienth2o.
-        # Reached target acme-finished-caclienth2o.target.
-        #
-        # Bad:
-        # curl: (60) SSL certificate problem: self-signed certificate in certificate chain
-        # More details here: https://curl.se/docs/sslcerts.html
-        #
-        # curl failed to verify the legitimacy of the server and therefore could not
-        # establish a secure connection to it. To learn more about this situation and
-        # how to fix it, please visit the webpage mentioned above.
-        catester.succeed("curl --insecure https://caclienth2o/ | grep \"Welcome to H2O!\"")
+        caclienth2o.succeed("systemctl restart h2o.service") # HACK
+        import time; time.sleep(5) #<<< another hack, sorry
+        catester.succeed("curl https://caclienth2o/ | grep \"Welcome to H2O!\"")
       '';
   }
 )
```
