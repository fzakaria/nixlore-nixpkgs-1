From: "charlottia" <charlottia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 31 Dec 2024 02:39:17 +0000
Message-ID: <367229.rc1899886983@nixpkgs.nixlore.dev>
In-Reply-To: <367229.rc1899874332@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev> <367229.rc1899874332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#discussion_r1899886983
X-GitHub-Login: charlottia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -1,24 +1,31 @@
> [...]
> +  ninja,
>    getent,
>    libiconv,
>    pcre2,
> +  pkg-config,
> +  sphinx,
>    gettext,
>    ncurses,

It's referenced on L318 and is (only) used in `preCheck`; from the current build instructions:

> Running fish requires:
>
> *    A terminfo database, typically from curses or ncurses (preinstalled on most *nix systems) - this needs to be the directory tree format, not the "hashed" database. If this is unavailable, fish uses an included xterm-256color definition.
