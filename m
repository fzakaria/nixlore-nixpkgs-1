From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Wed, 10 Jul 2024 08:50:57 +0000
Message-ID: <322573.rc1671886644@nixpkgs.nixlore.dev>
In-Reply-To: <322573.rc1671864926@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.rc1671864926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1671886644
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  };
> +
> +  buildInputs =
> +    # cpp is required for building workerd.
> +    # workerd is used for some wrangler subcommands.
> +    # non-linux platforms may experience errors
> +    # on certain subcommands due to this issue.
> +    lib.optional stdenv.isLinux

> ok i can do that, i just didn't want to make wrangler limited on mac, afaik they normally can download and use wrangler just fine, but the normal install is just pulling the binary from npm or something. i figured it would be better to at least let them use the commands that do work but i can see either way.

Yes but it would be too hard to maintain that, especially if you don't have a Darwin machine to test it locally. When a darwin user will want to use this package, they'll make the effort don't worry.
