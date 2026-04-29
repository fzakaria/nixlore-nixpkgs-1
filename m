From: "liljamo" <liljamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable option for TLS-ALPN-01 challenge instead of DNS or HTTP in ACME
Date: Wed, 29 Apr 2026 06:42:01 +0000
Message-ID: <268554.c4341465376@nixpkgs.nixlore.dev>
In-Reply-To: <268554@nixpkgs.nixlore.dev>
References: <268554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268554#issuecomment-4341465376
X-GitHub-Login: liljamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recently switched to TLS-ALPN-01, and made it work with:
```nix
# Only 443 is open, no 80.
networking.firewall.allowedTCPPorts = [443];

# I personally have haproxy in TCP mode which forwards related traffic to 8444.
security.acme.default.extraLegoFlags = ["--tls" "--tls.port=:8444"];
# Only used to satisfy the module requirements.
security.acme.default.webroot = "/var/lib/acme/acme-challenge";

# Create a cert entry manually.
security.acme.certs."domain.tld" = {};
# Use the cert entry above.
services.nginx.virtualHosts."domain.tld".useACMEHost = "domain.tld";
# Removing this also removed listen directives for some reason, but may be related
# to some other setting I have set. Realistically should not be needed.
services.nginx.virtualHosts."domain.tld".forceSSL = true;
```

This works, but seriously makes me consider if I'd be better off creating the config manually rather than using the NixOS module. Because the above config adds some "bloat" to the Nginx config, e.g the acme challenge locations for the HTTP-01 challenge.

I _might_ (given time at some point), try to add the TLS options for the ACME module, plus it'd be nice if the Nginx module itself had some sugar for this.
