From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Fri, 14 Jun 2024 23:04:37 +0000
Message-ID: <319516.rc1640429477@nixpkgs.nixlore.dev>
In-Reply-To: <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1640429477
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -126,95 +155,113 @@ let
> [...]
> -        type = types.nullOr types.int;
> +      soMark = lib.mkOption {
> +        description = ''
> +          Mark network packets with the SO_MARK sockoption with the specified value.
> +          Setting this option will also enable the required `CAP_NET_ADMIN` capability
> +          for the systemd service.
> +        '';
> +        type = lib.types.nullOr lib.types.int;

```suggestion
        type = lib.types.nullOr lib.types.ints.unsigned;
```
