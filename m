From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Certmgr fixes
Date: Wed, 05 Feb 2025 20:04:05 +0000
Message-ID: <379688.rc1943595317@nixpkgs.nixlore.dev>
In-Reply-To: <379688.patch.c484a9251b87@nixpkgs.nixlore.dev>
References: <379688@nixpkgs.nixlore.dev> <379688.patch.c484a9251b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379688#discussion_r1943595317
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
> @@ -148,6 +148,18 @@ in
>          address = "0.0.0.0";
>          tlsCert = cfsslCert;
>          tlsKey = cfsslKey;
> +        disable = [

Practically, `certmgr` only uses the `info`, `authsign` and `sign` endpoints and that's what we leave enabled.

Ideally, we should be using `multirootca` instead of `cfssl serve` which does properly restrict the endpoints to only the authenticated ones. That's a bit more involved though and this is easier to put in a PR.
