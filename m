From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.15.2 -> 1.16.0
Date: Sun, 13 Apr 2025 23:16:03 +0000
Message-ID: <397605.rc2041240038@nixpkgs.nixlore.dev>
In-Reply-To: <397605.patch.8fa3d003859d@nixpkgs.nixlore.dev>
References: <397605@nixpkgs.nixlore.dev> <397605.patch.8fa3d003859d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397605#discussion_r2041240038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
> @@ -32,6 +66,14 @@ buildGoModule (finalAttrs: {
> [...]
>      ];
>  
> +  postPatch = ''
> +    patchShebangs ./web/build.sh
> +  '';
> +
> +  preBuild = ''
> +    go generate ./... && ./web/build.sh && cp -r ${anubisXess}/xess.min.css ./xess

nit: we usually write one command per line and don't concatenate them with && for improved readability.
