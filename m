From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.7 -> 2.0.2
Date: Sat, 21 Dec 2024 14:05:07 +0000
Message-ID: <358877.rc1894634777@nixpkgs.nixlore.dev>
In-Reply-To: <358877.rc1894633795@nixpkgs.nixlore.dev>
References: <358877@nixpkgs.nixlore.dev> <358877.rc1894633795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358877#discussion_r1894634777
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -10,72 +10,61 @@
> [...]
> +      npm-hash
>        ;
> -    meta = meta-unwrapped;
> -
>    };
>  
> -  sysproxy-hash = "sha256-TEC51s/viqXUoEH9rJev8LdC2uHqefInNcarxeogePk=";
> +  npm-hash = "sha256-zsgZhLC+XUzlCUKKGAJV5MlSpWsoLmAgMwKkmAkAX9Q=";

Try to force a cache invalidation by changing this hash and calculate it again (hash `sha256-zsgZhLC+XUzlCUKKGAJV5MlSpWsoLmAgMwKkmAkAX9Q=` probably matches whatever you have in nix store and Nix is skipping it). If it generates `sha256-zsgZhLC+XUzlCUKKGAJV5MlSpWsoLmAgMwKkmAkAX9Q=`, it can be something else, but I very much think it will match my hash.
