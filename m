From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Thu, 29 Aug 2024 12:31:14 +0000
Message-ID: <337521.rc1736114363@nixpkgs.nixlore.dev>
In-Reply-To: <337521.rc1734295768@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev> <337521.rc1734295768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#discussion_r1736114363
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -168,8 +168,6 @@
>  , "prebuild-install"
>  , "prettier"
>  , "prettier-plugin-toml"
> -, "prisma"
> -, "@prisma/language-server"

> I wonder how useful it is when the version differs to the prisma package.

It's not optimal but it's mostly fine, it's only really a problem when there are new features that affect the Prisma schema language and that doesn't happen too often lately. But we should definitely extract it to a normal package and update it regularly.

> And I couldn't find any references to it so it's not used by anything within nixpkgs.

It's used by the users: https://github.com/search?type=code&q=%40prisma%2Flanguage-server+language%3ANix&l=Nix
