From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-httpd: init at 0.11.0
Date: Sat, 22 Jun 2024 05:24:50 +0000
Message-ID: <321580.rc1649566614@nixpkgs.nixlore.dev>
In-Reply-To: <321580.rc1649459472@nixpkgs.nixlore.dev>
References: <321580@nixpkgs.nixlore.dev> <321580.rc1649459472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321580#discussion_r1649566614
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +          lib.makeBinPath [
> +            git
> +            man-db
> +            openssh
> +            xdg-utils
> +          ]
> +        }"
> +    done

It failed tests without `git` and it needs `man-db` because `asciidoctor` creates then manpage. `xdg-open` is used by `rad-web` to open the browser. I think  `openssh` is mainly used for build scripts and signing and could be removed.
