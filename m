From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: propagate setSourceRoot
Date: Mon, 29 Apr 2024 18:12:51 +0000
Message-ID: <303217.rc1583511854@nixpkgs.nixlore.dev>
In-Reply-To: <303217.rc1581850433@nixpkgs.nixlore.dev>
References: <303217@nixpkgs.nixlore.dev> <303217.rc1581850433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303217#discussion_r1583511854
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -84,6 +84,7 @@ let
>      preBuild = args.preBuild or "";
>      postBuild = args.modPostBuild or "";
>      sourceRoot = args.sourceRoot or "";
> +    ${if args?setSourceRoot then "setSourceRoot" else null} = args.setSourceRoot;

Done.
