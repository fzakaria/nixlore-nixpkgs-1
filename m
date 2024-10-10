From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: init
Date: Thu, 10 Oct 2024 22:59:12 +0000
Message-ID: <347805.rc1796195356@nixpkgs.nixlore.dev>
In-Reply-To: <347805.patch.5a5c04d1ea83@nixpkgs.nixlore.dev>
References: <347805@nixpkgs.nixlore.dev> <347805.patch.5a5c04d1ea83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347805#discussion_r1796195356
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
> @@ -0,0 +1,159 @@
> [...]
> +          };
> +        };
> +      }
> +
> +      # Route system traffic via service for specified ports.
> +      (lib.mkIf cfg.configureFirewall {
> +        networking.firewall.extraCommands = ''
> +          iptables -t mangle -I POSTROUTING -p tcp -m multiport --dports ${ports} -m connbytes --connbytes-dir=original --connbytes-mode=packets --connbytes 1:6 -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${toString cfg.qnum} --queue-bypass

Is a custom networking script absolutely necessary here?
