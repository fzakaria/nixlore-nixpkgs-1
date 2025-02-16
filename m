From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.monty: cleanup & add missing test dependency
Date: Sun, 16 Feb 2025 23:53:45 +0000
Message-ID: <382662.rc1957447204@nixpkgs.nixlore.dev>
In-Reply-To: <382662.rc1957445794@nixpkgs.nixlore.dev>
References: <382662@nixpkgs.nixlore.dev> <382662.rc1957445794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382662#discussion_r1957447204
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
> @@ -2,81 +2,117 @@
> [...]
>      description = "Serves as a complement to the Python standard library by providing a suite of tools to solve many common problems";
>      longDescription = "
>        Monty implements supplementary useful functions for Python that are not part of the
>        standard library. Examples include useful utilities like transparent support for zipped files, useful design
>        patterns such as singleton and cached_class, and many more.
>      ";
>      homepage = "https://github.com/materialsvirtuallab/monty";
> -    changelog = "https://github.com/materialsvirtuallab/monty/releases/tag/${src.tag}";

I don't hate it, but I agree with the fact that not relying on `src.*` attributes is more robust (especially when overriding).
I definitely join you for the need of a consensus to not have to discuss this over and over.
