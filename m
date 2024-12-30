From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: update a few defaults
Date: Mon, 30 Dec 2024 15:49:08 +0000
Message-ID: <369242.rc1899635069@nixpkgs.nixlore.dev>
In-Reply-To: <369242.rc1899204372@nixpkgs.nixlore.dev>
References: <369242@nixpkgs.nixlore.dev> <369242.rc1899204372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369242#discussion_r1899635069
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
> @@ -59,6 +59,7 @@ runTest (
>  
>            services.nextcloud = {
>              enable = true;
> +            config.dbtype = "sqlite";

Hmm this won't work out as planned given that notify push is also part of that test and this doesn't seem to work with sqlite (though it doesn't complain when sqlite is configured and just fails at runtime cc @SuperSandro2000)
