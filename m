From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Tue, 07 May 2024 00:19:30 +0000
Message-ID: <309064.rc1591675642@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1591018554@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1591018554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1591675642
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41186,4 +41184,22 @@ with pkgs;
>    insulator2 = callPackage ../applications/misc/insulator2 {};
>  
>    animdl = python3Packages.callPackage ../applications/video/animdl { };
> +
> +  ### BY-NAME
> +
> +  duckstation = callPackage ../by-name/du/duckstation/package.nix {

> If the shaderc override is done in all-packages, then the user must also manually re-add the patches.

You are arguing that we should override _inside_ because of a hypothetical someone that wants to override _outside_. It looks self-defeating.

Also, if the person is interested in override shaderc as you suggest, what are the chances that this overridden shaderc would not be compatible with the patches we did inside the expression? (Indeed you suggested this at the end.)
