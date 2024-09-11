From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krohnkite: init at 0.9.7
Date: Wed, 11 Sep 2024 11:42:53 +0000
Message-ID: <340606.rc1754199918@nixpkgs.nixlore.dev>
In-Reply-To: <340606.patch.5757e527383d@nixpkgs.nixlore.dev>
References: <340606@nixpkgs.nixlore.dev> <340606.patch.5757e527383d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340606#discussion_r1754199918
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [
> +    kpackage
> +    zip
> +    kwin
> +  ];
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json

Have you asked upstream if it would be possible to add a lockfile?
It would be nice if we could drop this vendored lockfile

edit: I found https://github.com/anametologin/krohnkite/pull/40, looks like upstream doesn't see the benefit of a lockfile ~~maybe we can ask again nicely and convince them~~
