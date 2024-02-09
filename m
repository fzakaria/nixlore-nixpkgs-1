From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu: add conf option
Date: Fri, 09 Feb 2024 01:16:11 +0000
Message-ID: <287317.rc1483766892@nixpkgs.nixlore.dev>
In-Reply-To: <287317.patch.90b209079a68@nixpkgs.nixlore.dev>
References: <287317@nixpkgs.nixlore.dev> <287317.patch.90b209079a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287317#discussion_r1483766892
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu/default.nix b/pkgs/applications/misc/dmenu/default.nix
> @@ -13,10 +13,17 @@ stdenv.mkDerivation rec {
> [...]
> -    sed -ri -e 's!\<stest\>!'"$out/bin"'/&!g' dmenu_path
> -  '';
> +  postPatch =
> +    let
> +      # Allow users to set the config.def.h file containing the configuration
> +      configFile =
> +        if lib.isDerivation conf || builtins.isPath conf
> +        then conf else lib.writeText "config.def.h" conf;

```suggestion
        if lib.isDerivation conf || builtins.isPath conf then 
          conf 
        else
          lib.writeText "config.def.h" conf;
```
