From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs{28,29}: remove
Date: Wed, 12 Mar 2025 12:07:47 +0000
Message-ID: <386593.rc1991353444@nixpkgs.nixlore.dev>
In-Reply-To: <386593.rc1988104519@nixpkgs.nixlore.dev>
References: <386593@nixpkgs.nixlore.dev> <386593.rc1988104519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386593#discussion_r1991353444
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -412,12 +412,19 @@ mapAliases {
>    elixir_ls = elixir-ls; # Added 2023-03-20
>  
>    # Emacs
> +  emacs28 = throw "Emacs 28 is removed due to CVEs which are fixed in Emacs 30"; # Added 2025-03-03
>    emacs28-gtk2 = throw "emacs28-gtk2 was removed because GTK2 is EOL; migrate to emacs28{,-gtk3,-nox} or to more recent versions of Emacs."; # Added 2024-09-20

Oh, you are referring to the emacs28-gtk2 alias which is not touched by this PR.

If a user of that emacs28-gtk2 alias switches to emacs28 or emacs28-gtk3, he will follow instructions added by this PR to use emacs 30.  Yes, it is not great for a user to have to change attr twice, but I do not think it is confusing/misleading.
