From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sun, 16 Feb 2025 21:46:30 +0000
Message-ID: <378705.rc1957421704@nixpkgs.nixlore.dev>
In-Reply-To: <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1957421704
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/acme/server/default.nix b/nixos/tests/common/acme/server/default.nix
> @@ -100,28 +60,46 @@ in
> [...]
> -      127.0.0.1 ${domain}
> -      ${config.networking.primaryIPAddress} ${domain}
> -    '';
> +      # Extend /etc/hosts to resolve all configured certificates to their hosts.
> +      # This way, no DNS server will be needed to validate HTTP-01 certs.
> +      hosts = lib.attrsets.concatMapAttrs (_: node: let
> +        inherit (node.networking) primaryIPAddress primaryIPv6Address;
> +        ips = builtins.filter (ip: ip != "") [primaryIPAddress primaryIPv6Address];

To match the rest of the file:
```suggestion
        ips = builtins.filter (ip: ip != "") [ primaryIPAddress primaryIPv6Address ];
```
