From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Wed, 28 Aug 2024 08:57:00 +0000
Message-ID: <337521.rc1734281219@nixpkgs.nixlore.dev>
In-Reply-To: <337521.rc1733329272@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev> <337521.rc1733329272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#discussion_r1734281219
X-GitHub-Login: aqrln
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

No, the list of files necessary for each package is specified in the `files` property in the corresponding `package.json`.
