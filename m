From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Mon, 27 May 2024 17:52:13 +0000
Message-ID: <315149.rc1616297246@nixpkgs.nixlore.dev>
In-Reply-To: <315149.patch.1652a914fd32@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev> <315149.patch.1652a914fd32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#discussion_r1616297246
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -191,7 +191,10 @@ in {
>        };
>      };
>  
> -    programs.steam.extraPackages = cfg.fontPackages;
> +    programs.steam.extraPackages = [ (pkgs.runCommand "X11-fonts" { preferLocalBuild = true; } ''
> +      mkdir -p "$out/share"
> +      ln -s "${pkgs.symlinkJoin { name = "steam-fonts"; paths = cfg.fontPackages; }}/share/fonts" "$out/share/fonts"
> +    '')];

It is enough to just change the type of `extraPackages` and `fontPackages` to `types.listOf types.path`.  After skimming through codes related to steam, buildFHSEnv and [buildEnv][1], I find that the `package` type is stronger than needed and the `path` type can be handled.

[1]: https://github.com/NixOS/nixpkgs/blob/2cd4abd34d2eddacb62f60a4c157a0a0c8d1817d/pkgs/build-support/buildenv/default.nix#L58-L72
