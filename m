From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Fri, 21 Nov 2025 15:44:17 +0000
Message-ID: <422308.rc2550189807@nixpkgs.nixlore.dev>
In-Reply-To: <422308.rc2550056430@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.rc2550056430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2550189807
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -585,12 +633,13 @@ lib.makeScope pkgs.newScope (
> [...]
>                buildInputs = [
>                  pcre2
>                ]
> -              ++ lib.optional (
> +              ++ lib.optionals (
>                  !stdenv.hostPlatform.isDarwin && lib.meta.availableOn stdenv.hostPlatform valgrind
> -              ) valgrind.dev;
> +              ) [ valgrind.dev ];

Fair enough, you're right. I moved it in its own commit.
