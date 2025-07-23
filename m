From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Wed, 23 Jul 2025 08:11:52 +0000
Message-ID: <416148.rc2224764358@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2223938594@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2223938594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2224764358
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,593 @@
> [...]
> +        experimental.plugins.badger = {
> +          moduleName = "github.com/fosrl/badger";
> +          version = "v1.1.0";
> +        };
> +        log = {
> +          level = "INFO";
> +          format = "common";
> +        };

Sadly, this is still necessary as of 1.2. It's removed in 1.5 and above, for which https://github.com/NixOS/nixpkgs/pull/419533 needs to go through first. Post 1.5 we can slim this down to around 5 lines :)
