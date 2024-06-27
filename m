From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Thu, 27 Jun 2024 18:02:10 +0000
Message-ID: <322815.rc1657572091@nixpkgs.nixlore.dev>
In-Reply-To: <322815.rc1656950017@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.rc1656950017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1657572091
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,357 @@
> [...]
> +      (mapAttrsToList
> +        (fedimintdName: cfg: [
> +          {
> +            assertion = cfg.p2p.address != null;
> +            message = ''
> +              `services.fedimintd.${fedimintdName}.p2p.address` must be set to address reachable by other peers.
> +
> +              Example: `fedimint://p2p.mymint.org`.

Good point. I went with `url`, as we do require `protocol://name`
