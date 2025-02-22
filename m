From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 03:21:32 +0000
Message-ID: <383282.rc1966413123@nixpkgs.nixlore.dev>
In-Reply-To: <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966413123
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -258,6 +384,67 @@ in
> [...]
> +        tlsServices = map (certName: "acme-${certName}.service") certNames.all;
> +      in
> +      mkIf (certNames.all != [ ]) {
> +        wantedBy = tlsServices ++ [ "multi-user.target" ];
> +        before = tlsTargets;
> +        after = tlsServices;
> +        unitConfig = {
> +          ConditionPathExists = lib.optionals (tlsServices != [ ]) (

At this point, is it possible for `tlsServices` to be `[]`? IIUC, the `mkIf` above would prevent that. Perhaps this could be an assert instead?
