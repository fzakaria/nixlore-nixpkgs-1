From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-nats-exporter: Always update test certificates
Date: Wed, 03 Apr 2024 16:11:28 +0000
Message-ID: <301278.rc1550049207@nixpkgs.nixlore.dev>
In-Reply-To: <301278.patch.d55c4a2990b6@nixpkgs.nixlore.dev>
References: <301278@nixpkgs.nixlore.dev> <301278.patch.d55c4a2990b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301278#discussion_r1550049207
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/nats-exporter.nix b/pkgs/servers/monitoring/prometheus/nats-exporter.nix
> @@ -13,9 +13,22 @@ buildGoModule rec {
> [...]
> +    # Test certs checked in to src github have a short expiry; about
> +    # a month. Regenerate the certs (with the provided script) so we
> +    # can still run the checkPhase.
> +    (
> +        set -euo pipefail -x
> +        cd ./test/certs
> +        rm -f -- ca.pem client.key client.pem server.key server.pem
> +        bash -euo pipefail -x ./generate-certs.sh

How about upstreaming the `set -euo pipefail` to eventually be contained in that script itself?

Ah, probably `-x` and the `rm -f -- ...` would be useful there as well.
