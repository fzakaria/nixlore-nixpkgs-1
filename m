From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: build cache per package
Date: Thu, 05 Jun 2025 15:40:41 +0000
Message-ID: <414076.rc2129151690@nixpkgs.nixlore.dev>
In-Reply-To: <414076.patch.5a60010f3893@nixpkgs.nixlore.dev>
References: <414076@nixpkgs.nixlore.dev> <414076.patch.5a60010f3893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414076#discussion_r2129151690
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -69,15 +130,7 @@ in
> [...]
> -            {
> -              nativeBuildInputs = [ cfg.package ];
> -            }
> -            ''
> -              echo "MANDB_MAP ${cfg.manualPages}/share/man $out" > man.conf
> -              mandb -C man.conf -psc >/dev/null 2>&1
> -            '';
> +        manualCache = mergedMandb;

Nit: It might be more readable to put here all the code from the above.
