From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chance: init at 4.0.0
Date: Tue, 09 Jul 2024 10:08:44 +0000
Message-ID: <324090.rc1670196872@nixpkgs.nixlore.dev>
In-Reply-To: <324090.rc1667494323@nixpkgs.nixlore.dev>
References: <324090@nixpkgs.nixlore.dev> <324090.rc1667494323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324090#discussion_r1670196872
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chance/package.nix b/pkgs/by-name/ch/chance/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    repo = "rollit";
> +    rev = finalAttrs.version;
> +    hash = "sha256-2lZ7iMHMFE1wTSlJj0mIUV62jO0NundYiOC8rdUJGkQ=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;
> +    name = "chance-${finalAttrs.version}";

It's a pretty common pattern, @Aleksanaa treewide pull request soon? :P 
https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+cargoDeps+%3D+rustPlatform.fetchCargoTarball+name+%3D+%22%24%7Bpname%7D-%24%7Bversion%7D%22&type=code
