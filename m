From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: disable rate limiting to fix the test
Date: Sun, 19 Jan 2025 17:30:13 +0000
Message-ID: <374984.rc1921599245@nixpkgs.nixlore.dev>
In-Reply-To: <374984.patch.17f38bc01dd5@nixpkgs.nixlore.dev>
References: <374984@nixpkgs.nixlore.dev> <374984.patch.17f38bc01dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374984#discussion_r1921599245
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1333,7 +1333,14 @@ in
> [...]
> -      unitConfig.ConditionPathExists = optionals (sslServices != []) (map (certName: certs.${certName}.directory + "/fullchain.pem") vhostCertNames);
> +      unitConfig = {
> +        ConditionPathExists = optionals (sslServices != []) (map (certName: certs.${certName}.directory + "/fullchain.pem") vhostCertNames);
> +        # Disable rate limiting for this, because it may be triggered quickly a bunch of times
> +        # if a lot of certificates are renewed in quick succession. The reload itself is cheap,
> +        # so even doing a lot of them in a short burst is fine.
> +        # FIXME: there's probably a better way to do this.
> +        StartLimitIntervalSec = 0;

FWIW, `DefaultStartLimitIntervalSec=10`, `DefaultStartLimitBurst=5`, so by default restarting more than once every 2 seconds would cause the rate limit to be hit. 

Might make sense to also set `RestartSteps` and `RestartMaxDelaySec` so it backs-off with successive attempts, as `RestartSec` is only 100ms by default (or RestartSec could be increased, 100ms might just be unnecessarily fast.
