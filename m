From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: quote paths, use `lib.getExe'`
Date: Tue, 01 Apr 2025 01:04:04 +0000
Message-ID: <380092.rc2021971533@nixpkgs.nixlore.dev>
In-Reply-To: <380092.patch.f698e18f9b90@nixpkgs.nixlore.dev>
References: <380092@nixpkgs.nixlore.dev> <380092.patch.f698e18f9b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380092#discussion_r2021971533
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
> @@ -56,30 +57,34 @@ let
> [...]
>            ${lib.concatStringsSep "\n" (
> -            lib.mapAttrsToList (name: value: "ln -s ${value} $out/plugins/${name}") plugins
> +            lib.mapAttrsToList (name: value: ''
> +              mkdir -p "$out/plugins/${name}"
> +              ln -s ${value}/main.lua "$out/plugins/${name}/main.lua"
> +            '') plugins
>            )}
> +          ${lib.optionalString (mainLua != null) "ln -s ${mainLua} \"$out/plugins/main.lua\""}

I think there's still a misunderstanding. The plugins directory just contains the plugins and they each have the `main.lua` entrypoint. There isn't a `main.lua` in the plugins directory. https://yazi-rs.github.io/docs/plugins/overview
https://github.com/user-attachments/assets/8b4fda23-f9fc-49b0-9b54-1e7e2ecd3676
