From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 08 Jul 2025 04:13:01 +0000
Message-ID: <398587.rc2191434504@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2191428277@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2191428277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2191434504
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firewall.nix b/nixos/tests/firewall.nix
> @@ -37,26 +39,29 @@
> [...]
> +                  to = 10005;
> +                }
> +              ];
> +            };
>            };
>          };
> -        networking.nftables.enable = nftables;
> +        services.firewalld.enable = backend == "firewalld";

No, because we select backend based on what's enabled.  This will create an infinite recursion.

https://github.com/NixOS/nixpkgs/pull/398587/files#diff-9556b03f8bbc511b6349d6b68a4ee55aa2be8416c3ad3c4c08a5e94dcc594b23R89-R95
