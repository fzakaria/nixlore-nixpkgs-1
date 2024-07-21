From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revolver: init at 0.2.4-unstable-2020-09-30
Date: Sun, 21 Jul 2024 20:35:37 +0000
Message-ID: <327424.rc1685808179@nixpkgs.nixlore.dev>
In-Reply-To: <327424.rc1685799058@nixpkgs.nixlore.dev>
References: <327424@nixpkgs.nixlore.dev> <327424.rc1685799058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327424#discussion_r1685808179
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revolver/package.nix b/pkgs/by-name/re/revolver/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  dontBuild = true;
> +  doInstallCheck = true;
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  propagatedBuildInputs = [
> +    zsh
> +    ncurses
> +  ];

They are now `buildInputs`, with `tput` (from `ncurses`) patched with `substituteInPlace`.

At this point, however, I'm confused on the differences between `propagatedBuildInputs` and `buildInputs`.

Having these packages not propagated means that they are not added to `PATH` when downstream dependencies are installed? Am I missing something?

Edit: upon experimenting, seems like so.
