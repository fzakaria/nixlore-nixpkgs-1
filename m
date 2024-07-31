From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 31 Jul 2024 12:46:18 +0000
Message-ID: <331150.rc1698449715@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1698368391@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1698368391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1698449715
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

Sure thing (done), but I'd like to document _somewhere_ that users should usually use the "unfree" version.

If they don't, then many mod archives will be unsupported. Upstream have already voiced concern over distributing a package without unrar support...

Maybe this should kinda documentation should go on the wiki?

Or maybe we should switch things up and have the "main" `nexusmods-app` be unfree while offering a free variant without unrar support?
