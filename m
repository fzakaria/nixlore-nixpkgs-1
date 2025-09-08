From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udp-over-tcp: init at 0.4.0 (+ nixos/udp-over-tcp)
Date: Mon, 08 Sep 2025 13:59:53 +0000
Message-ID: <418826.rc2330345692@nixpkgs.nixlore.dev>
In-Reply-To: <418826.patch.b5fff63550c8@nixpkgs.nixlore.dev>
References: <418826@nixpkgs.nixlore.dev> <418826.patch.b5fff63550c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418826#discussion_r2330345692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/udp-over-tcp.nix b/nixos/modules/services/networking/udp-over-tcp.nix
> @@ -0,0 +1,204 @@
> [...]
> +    forward = lib.mkOption {
> +      type = lib.types.str;
> +      description = ''
> +        The IP and port to forward all traffic to.
> +      '';
> +    };
> +    recvBufferSize = lib.mkOption {
> +      type = lib.types.nullOr lib.types.int;

Maybe we can use some types.ints.positive here?
