From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: update a few defaults
Date: Mon, 30 Dec 2024 11:41:58 +0000
Message-ID: <369242.rc1899487238@nixpkgs.nixlore.dev>
In-Reply-To: <369242.rc1899204372@nixpkgs.nixlore.dev>
References: <369242@nixpkgs.nixlore.dev> <369242.rc1899204372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369242#discussion_r1899487238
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

Hmm, fair.
I'm inclined to go for
* `basic` testing all defaults (i.e. postgresql)
* `with-sqlite-and-redis` to have Redis and sqlite coverage (it's good to have coverage for each DB and caching approach, but I don't recall a single issue in several years of maintaining this that we would've caught by testing all combinations of that).
