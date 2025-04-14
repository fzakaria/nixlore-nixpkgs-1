From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.15.2 -> 1.16.0
Date: Mon, 14 Apr 2025 01:11:10 +0000
Message-ID: <397605.rc2041274959@nixpkgs.nixlore.dev>
In-Reply-To: <397605.rc2041240038@nixpkgs.nixlore.dev>
References: <397605@nixpkgs.nixlore.dev> <397605.rc2041240038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397605#discussion_r2041274959
X-GitHub-Login: ryand56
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

Ah, didn't know. I'll remember for next time
