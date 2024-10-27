From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/duckdns: init module
Date: Sun, 27 Oct 2024 13:32:17 +0000
Message-ID: <294489.rc1818100368@nixpkgs.nixlore.dev>
In-Reply-To: <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
References: <294489@nixpkgs.nixlore.dev> <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294489#discussion_r1818100368
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckdns.nix b/nixos/modules/services/misc/duckdns.nix
> @@ -0,0 +1,98 @@
> [...]
> +        export DUCKDNS_TOKEN=$(systemd-creds cat DUCKDNS_TOKEN_FILE)
> +        ${lib.optionalString (cfg.domains != null) ''
> +          export DUCKDNS_DOMAINS='${lib.strings.concatStringsSep "," cfg.domains}'
> +        ''}
> +        ${lib.optionalString (cfg.domainsFile != null) ''
> +          export DUCKDNS_DOMAINS=$(systemd-creds cat DUCKDNS_DOMAINS_FILE | sed -z 's/\n/,/g')
> +        ''}
> +        curl --no-progress-meter -k -K- <<< "url = \"https://www.duckdns.org/update?domains=$DUCKDNS_DOMAINS&token=$DUCKDNS_TOKEN&ip=\"" | grep -v "KO"

Although I don't know the full response from that curl command, I generally think it's better to check for success response ("OK") than the absence of error response ("KO").

Also, I'd feel better about the robustness of this code if errors from curl were detected, i.e. checking the exit code.
