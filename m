From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/duckdns: init module
Date: Sat, 09 Mar 2024 22:21:03 +0000
Message-ID: <294489.rc1518673493@nixpkgs.nixlore.dev>
In-Reply-To: <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
References: <294489@nixpkgs.nixlore.dev> <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294489#discussion_r1518673493
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckdns.nix b/nixos/modules/services/misc/duckdns.nix
> @@ -0,0 +1,67 @@
> [...]
> +        export DUCKDNS_TOKEN=$(${pkgs.systemd}/bin/systemd-creds cat DUCKDNS_TOKEN_FILE)
> +        ${lib.optionalString (cfg.domains != null) ''
> +          export DUCKDNS_DOMAINS='${lib.strings.concatStringsSep "," cfg.domains}'
> +        ''}
> +        ${lib.optionalString (cfg.domainsFile != null) ''
> +          export DUCKDNS_DOMAINS=$(${pkgs.systemd}/bin/systemd-creds cat DUCKDNS_DOMAINS_FILE | ${pkgs.gnused}/bin/sed -z 's/\n/,/g')
> +        ''}
> +      echo url="https://www.duckdns.org/update?domains=$DUCKDNS_DOMAINS&token=$DUCKDNS_TOKEN&ip=" | ${pkgs.curl}/bin/curl -k -K - | grep -vz "KO"

Echoing the query string like this exposes the secret to all (unprivileged) processes on the system -- can we avoid that?
