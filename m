From: "greed42" <greed42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-nats-exporter: Always update test certificates
Date: Wed, 03 Apr 2024 17:05:37 +0000
Message-ID: <301278.rc1550130225@nixpkgs.nixlore.dev>
In-Reply-To: <301278.rc1550049207@nixpkgs.nixlore.dev>
References: <301278@nixpkgs.nixlore.dev> <301278.rc1550049207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301278#discussion_r1550130225
X-GitHub-Login: greed42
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

Well the `-x` is probably more personal preference, I'd much prefer all build steps have it....

The others definitely can go upstream; https://github.com/nats-io/prometheus-nats-exporter/pull/286 for that.
