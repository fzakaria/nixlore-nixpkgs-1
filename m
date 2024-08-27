From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.2.13 -> 4.3.0
Date: Tue, 27 Aug 2024 04:41:59 +0000
Message-ID: <337545.rc1732116971@nixpkgs.nixlore.dev>
In-Reply-To: <337545.rc1732084350@nixpkgs.nixlore.dev>
References: <337545@nixpkgs.nixlore.dev> <337545.rc1732084350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337545#discussion_r1732116971
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -708,13 +711,27 @@ in {
> [...]
> +        if ! test -f /var/lib/mastodon/secrets/active-record-encryption-key-derivation-salt; then
> +          mkdir -p /var/lib/mastodon/secrets
> +          bin/rails db:encryption:init | grep --only-matching "ACTIVE_RECORD_ENCRYPTION_KEY_DERIVATION_SALT=[^ ]\+" | sed 's/^ACTIVE_RECORD_ENCRYPTION_KEY_DERIVATION_SALT=//' > /var/lib/mastodon/secrets/active-record-encryption-key-derivation-salt
> +        fi
> +
> +        if ! test -f /var/lib/mastodon/secrets/active-record-encryption-primary-key; then
> +          mkdir -p /var/lib/mastodon/secrets
> +          bin/rails db:encryption:init | grep --only-matching "ACTIVE_RECORD_ENCRYPTION_PRIMARY_KEY=[^ ]\+" | sed 's/^ACTIVE_RECORD_ENCRYPTION_PRIMARY_KEY=//' > /var/lib/mastodon/secrets/active-record-encryption-deterministic-key

Yeah, the keys are independent of each other.
I haven't finished this piece of code yet.
