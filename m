From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Fri, 21 Feb 2025 14:26:47 +0000
Message-ID: <383282.rc1965562340@nixpkgs.nixlore.dev>
In-Reply-To: <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1965562340
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -203,12 +322,18 @@ in
> [...]
>        wantedBy = [ "multi-user.target" ];
> -      after = [ "network.target" ];
> +      # Since H2O will be hosting the challenges, H2O must be started
> +      before = builtins.map (certName: "acme-${certName}.service") certNames.dependent;
> +      after =
> +        [ "network.target" ]
> +        ++ builtins.map (certName: "acme-selfsigned-${certName}.service") certNames.all
> +        ++ builtins.map (certName: "acme-${certName}.service") certNames.independent; # avoid loading self-signed key w/ real cert, or vice-versa

Sorry, I don't understand this comment. Perhaps related to my confusion above about why we'd be selfsigning certs we intend to fetch via ACME.
