From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 31 Jul 2024 15:51:12 +0000
Message-ID: <331150.rc1698746577@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1698368391@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1698368391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1698746577
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -1,114 +1,167 @@
> [...]
>    };
> 
>    meta = {
> -    description = "Game mod installer, creator and manager";
> +    description =
> +      "Game mod manager, "
> +      + (if enableUnfree then "includes" else "use the unfree version if you need")
> +      + " support for mods packaged in RAR files";

Ah, I wasn't aware of `longDescription`. Perhaps that is a more suitable place for this kind of information?

EDIT: implemented in #331355
