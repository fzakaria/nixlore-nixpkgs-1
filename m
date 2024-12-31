From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Tue, 31 Dec 2024 09:25:08 +0000
Message-ID: <369415.rc1900008894@nixpkgs.nixlore.dev>
In-Reply-To: <369415.patch.c772c5333bec@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev> <369415.patch.c772c5333bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#discussion_r1900008894
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5919,6 +5919,8 @@ with pkgs;
>  
>    devpi-server = python3Packages.callPackage ../development/tools/devpi-server { };
>  
> +  dprint.plugins = recurseIntoAttrs (callPackage ../by-name/dp/dprint/plugins { });

Hydra will not find the plugins when attached like this. Because recurseIntoAttrs isn't applied to dprint itself, it won't know to go one level deeper.

Instead, expose the plugins as dprint-plugins, and then re-expose them in the dprint package passthru.plugins.
