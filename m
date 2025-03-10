From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rauthy: init
Date: Mon, 10 Mar 2025 19:40:12 +0000
Message-ID: <371091.rc1987912878@nixpkgs.nixlore.dev>
In-Reply-To: <371091.rc1986353871@nixpkgs.nixlore.dev>
References: <371091@nixpkgs.nixlore.dev> <371091.rc1986353871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371091#discussion_r1987912878
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rauthy.nix b/nixos/tests/rauthy.nix
> @@ -0,0 +1,38 @@
> [...]
> +          ensureUsers = [
> +            {
> +              name = "rauthy";
> +              ensureDBOwnership = true;
> +            }
> +          ];
> +        };
> +      };

Yes, it should be conditional as well. Or maybe shouldn't even be included as you suggested in the comment, in case someone wants to use postgresql instead of hiqlite, they can do that by writing something similar to this
