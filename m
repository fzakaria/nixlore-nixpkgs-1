From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .envrc: add dotenv_if_exists
Date: Fri, 26 Jul 2024 16:22:37 +0000
Message-ID: <327493.rc1693318232@nixpkgs.nixlore.dev>
In-Reply-To: <327493.rc1693313037@nixpkgs.nixlore.dev>
References: <327493@nixpkgs.nixlore.dev> <327493.rc1693313037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327493#discussion_r1693318232
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.envrc b/.envrc
> @@ -1 +1,6 @@
>  use nix
> +
> +# following the advice from https://github.com/direnv/direnv/wiki/.envrc-Boilerplate
> +# load developer's own local .env
> +
> +dotenv_if_exists || direnv status # https://direnv.net/man/direnv-stdlib.1.html

I don't know... maybe you shouldn't? that's probably the bad "side effects" and can give surprises.

I think the upstream decides to remove the .envrc after all. So I guess, we are gonna be back to the previous status quo.

I actually wouldn't mind much, and started to commit .envrc in other projects after I saw the wki page on direnv...
