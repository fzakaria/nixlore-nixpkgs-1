From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools: use version
Date: Thu, 28 Nov 2024 20:29:54 +0000
Message-ID: <359930.rc1862664611@nixpkgs.nixlore.dev>
In-Reply-To: <359930.rc1862624654@nixpkgs.nixlore.dev>
References: <359930@nixpkgs.nixlore.dev> <359930.rc1862624654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359930#discussion_r1862664611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -26,7 +26,7 @@ rec {
>      ];
>    };
>  
> -  extract = args@{ name ? "${args.pname}-${args.version}", postExtract ? "", src, ... }: pkgs.runCommand "${name}-extracted" {
> +  extract = args@{ pname, version , postExtract ? "", src, ... }: pkgs.runCommand "${pname}-${version}-extracted" {

Maybe we should abort if name is passed with an appropriate error?
