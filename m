From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hareThirdParty.hare-toml: init at 0.1.0
Date: Tue, 19 Dec 2023 14:12:04 +0000
Message-ID: <271761.rc1431457721@nixpkgs.nixlore.dev>
In-Reply-To: <271761.rc1428852053@nixpkgs.nixlore.dev>
References: <271761@nixpkgs.nixlore.dev> <271761.rc1428852053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271761#discussion_r1431457721
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/hare-third-party/hare-toml/default.nix b/pkgs/development/hare-third-party/hare-toml/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "PREFIX=${builtins.placeholder "out"}"
> +  ];
> +
> +  checkTarget = "check_local";
> +
> +  doCheck = true;
> +
> +  dontConfigure = true;

It does, it's a `Hare` specific thing: It looks for its third party libraries on `<prefix>/src/hare/third-party` --- see [here](https://git.sr.ht/~sircmpwn/hare/tree/546650055c9ee84b467ebafadee45c36322b1e12/item/configs/linux.mk#L29) for the related make variable embedded on the binary.
