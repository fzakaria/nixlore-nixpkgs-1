From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Fri, 01 Dec 2023 19:07:42 +0000
Message-ID: <269551.rc1412477938@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1412393506@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1412393506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1412477938
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -89,6 +89,10 @@ rec {
>          # is why we use the more obscure "bfd" and not "binutils" for this
>          # choice.
>          else                                     "bfd";
> +      # The standard lib directory name on *other* implementations of this system, not nixpkgs'
> +      libDir = if final.isLinux && (final.isx86_64 || final.isMips64 || final.isPower64)

In that case I think the comment could be improved — it would be good if it was more precise than "*other* implementations" ("that binaries distributed for this platform will commonly use"?)
