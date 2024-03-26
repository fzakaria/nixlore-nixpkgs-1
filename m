From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Tue, 26 Mar 2024 22:28:31 +0000
Message-ID: <296718.rc1540189810@nixpkgs.nixlore.dev>
In-Reply-To: <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1540189810
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,210 @@
> [...]
> +          logging = {
> +            min_level = "info";
> +            writers = singleton {
> +              type = "stdout";
> +              format = "pretty-colored";
> +              time_format = " ";
> +            };
> +          };

I wonder if we should configure encryption by default. It is getting a bit into the opinionated zone but I like encouraging secure options.

https://github.com/NixOS/nixpkgs/blob/8ab9a91a1a26752572d2147933caf8ab6faa5f3f/nixos/modules/services/matrix/mautrix-facebook.nix#L46-L55
