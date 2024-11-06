From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: Fix `meta.mainProgram`
Date: Wed, 06 Nov 2024 21:40:58 +0000
Message-ID: <354087.rc1831745348@nixpkgs.nixlore.dev>
In-Reply-To: <354087.patch.ddffc3e130fc@nixpkgs.nixlore.dev>
References: <354087@nixpkgs.nixlore.dev> <354087.patch.ddffc3e130fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354087#discussion_r1831745348
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -117,6 +116,6 @@ let
>      ];
>    };
>  in {
> -  mumble  = client source;
> -  murmur  = server source;
> +  mumble  = client source // {meta.mainProgram = "mumble";};
> +  murmur  = server source // {meta.mainProgram = "mumble-server";};

Doesn't this need recursive merging?
