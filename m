From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scaphandre: 0.5.0 -> 1.0.0
Date: Wed, 20 Mar 2024 13:22:20 +0000
Message-ID: <297444.rc1532071574@nixpkgs.nixlore.dev>
In-Reply-To: <297444.patch.fdca30f2f5ba@nixpkgs.nixlore.dev>
References: <297444@nixpkgs.nixlore.dev> <297444.patch.fdca30f2f5ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297444#discussion_r1532071574
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scaphandre/default.nix b/pkgs/servers/scaphandre/default.nix
> @@ -13,16 +13,22 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-cXwgPYTgom4KrL/PH53Fk6ChtALuMYyJ/oTrUKHCrzE=";
> +    hash = "sha256-Y3TZJJ6ypZGGIEApDqiID7xWOSFTVjNQeDSomR3v5gY=";
>    };
>  
> -  cargoSha256 = "sha256-Vdkq9ShbHWepvIgHPjhKY+LmhjS+Pl84QelgEpen7Qs=";
> +  patches = [ ./cargo-version.patch ];

Can we put https://github.com/hubblo-org/scaphandre/commit/eebb06b6ea0d5209c34f88d7a7376a3205305675 and https://github.com/hubblo-org/scaphandre/commit/b27925f3d2ef44359a4f132b5bc1b6b5fc37c4f3 in `cargoPatches` so as not to pull a giant Cargo lock file into Nixpkgs?
