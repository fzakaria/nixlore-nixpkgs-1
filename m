From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpg-mdp: 0.7.4 -> 0.7.5
Date: Tue, 13 May 2025 22:16:10 +0000
Message-ID: <406832.rc2087708941@nixpkgs.nixlore.dev>
In-Reply-To: <406832.patch.21bf349b5595@nixpkgs.nixlore.dev>
References: <406832@nixpkgs.nixlore.dev> <406832.patch.21bf349b5595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406832#discussion_r2087708941
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpg-mdp/package.nix b/pkgs/by-name/gp/gpg-mdp/package.nix
> @@ -1,53 +1,55 @@
> [...]
> -      url = "https://github.com/tamentis/mdp/commit/95c77de3beb96dc7c76ff36d3f3dfb18411d7c54.patch";
> -      sha256 = "1j6yvjzkx31b758yav4arhlm5ig7phl8mgx4fcwj7lm2pfvzwcsz";
> -    })
> -  ];
> +
>    buildInputs = [ ncurses ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-D_POSIX_C_SOURCE";

What's the need for this? Could do with an explanatory comment, but it breaks the build on darwin so it at least needs to be made conditional.
