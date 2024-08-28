From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Wed, 28 Aug 2024 19:28:38 +0000
Message-ID: <337521.rc1735188155@nixpkgs.nixlore.dev>
In-Reply-To: <337521.rc1733329272@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev> <337521.rc1733329272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#discussion_r1735188155
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma/package.nix b/pkgs/by-name/pr/prisma/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +      cp -r $package/{node_modules,package.json} $out/lib/node_modules/prisma/$package
> +
> +      if [ -d $package/dist ]; then
> +        cp -r $package/dist $out/lib/node_modules/prisma/$package
> +      elif [ -d $package/build ]; then
> +        cp -r $package/build $out/lib/node_modules/prisma/$package
> +      fi

The CLI depends on a bunch of other workspace packages. I'm not sure if there's an easy way to figure out which ones, and I don't wanna hardcode that.
