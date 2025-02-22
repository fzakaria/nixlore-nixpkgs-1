From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 02:55:46 +0000
Message-ID: <383282.rc1966407211@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1965557877@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1965557877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966407211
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

Yes! I didn't not mean to imply you should change the test, haha. Just wanted to prove that lassulus was right.

The right fix feels like some sort of systemd dependency between the acme stuff and the h2o service. Or perhaps there's a signal we can send h2o telling it to reload it's config?
