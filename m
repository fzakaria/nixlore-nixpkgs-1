From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 26 Nov 2024 17:12:07 +0000
Message-ID: <332699.rc1858942660@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1858741357@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1858741357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1858942660
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/taler/exchange.nix b/nixos/modules/services/finance/taler/exchange.nix
> @@ -0,0 +1,148 @@
> [...]
> +              internal = true;
> +              default = "postgres:///taler-exchange-httpd";
> +              description = "Database connection URI.";
> +            };
> +          };
> +        };
> +      };
> +      default = { };

Nixpkgs/NixOS don't really provide the infrastructure for showing and maintaining configuration samples. This was a matter of discussion repeatedly, and my conclusion is that it needs to be addressed systematically. Stuffing things where one happens to walk around may be a quick fix but won't change anything about lack of discoverability and keeping samples in sync with the code.

We have a prototype for what that could look like over at [NGIpkgs](https://github.com/ngi-nix/ngipkgs/tree/main/projects) with a crude, PoC rendering here: https://ngi-nix.github.io/ngipkgs/

While I agree with the problem statement, it shouldn't be a blocker for this PR.
