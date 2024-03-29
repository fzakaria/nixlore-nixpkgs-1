From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/invidious-router: init module
Date: Fri, 29 Mar 2024 10:04:23 +0000
Message-ID: <299866.rc1544316014@nixpkgs.nixlore.dev>
In-Reply-To: <299866.rc1544191832@nixpkgs.nixlore.dev>
References: <299866@nixpkgs.nixlore.dev> <299866.rc1544191832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299866#discussion_r1544316014
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/invidious-router.nix b/nixos/modules/services/misc/invidious-router.nix
> @@ -0,0 +1,121 @@
> [...]
> +            enabled = true;
> +            qty_of_top_results = 3;
> +          };
> +          minimum_ratio = 0.2;
> +          remove_no_ratio = true;
> +          text_not_present = "YouTube is currently trying to block Invidious instances";
> +        };
> +      };

In that case your settings.app.listen is breaking the manual, since it's depending on config. so you either need to hardcode the default listenAddress in the default or introduce an extra option for it.
