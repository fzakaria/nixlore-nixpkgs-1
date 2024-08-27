From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumper: init at 0-unstable-2024-08-26
Date: Tue, 27 Aug 2024 17:24:38 +0000
Message-ID: <337490.rc1733266674@nixpkgs.nixlore.dev>
In-Reply-To: <337490.patch.199acd6d8c62@nixpkgs.nixlore.dev>
References: <337490@nixpkgs.nixlore.dev> <337490.patch.199acd6d8c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337490#discussion_r1733266674
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumper/package.nix b/pkgs/by-name/ju/jumper/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgs.which # removes comp warning
> +  ];
> +
> +  buildInputs = [
> +    pkgs.fzf # enables fuzzy finding

Even if `fzf` is put into `buildInputs` it will only be present during the build process.

Even if you used `makeWrapper`'s `wrapProgram` command to add fzf to the `PATH`, it probably wouldn't really work, since fzf is only used in the bash script that's being emitted.

So you probably will have to patch `src/shell.c` to replace all calls to `fzf` by the result of `lib.getExe fzf`.
