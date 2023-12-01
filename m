From: "lizelive" <lizelive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix blender wrapper mainProgram
Date: Fri, 01 Dec 2023 18:13:43 +0000
Message-ID: <268003.rc1412433405@nixpkgs.nixlore.dev>
In-Reply-To: <268003.rc1400107058@nixpkgs.nixlore.dev>
References: <268003@nixpkgs.nixlore.dev> <268003.rc1400107058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268003#discussion_r1412433405
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/wrapper.nix b/pkgs/applications/misc/blender/wrapper.nix
> @@ -8,7 +8,8 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = blender.pname + "-wrapped";
>    src = blender;
>  
> -  inherit (blender) version meta;
> +  inherit (blender) version;
> +  meta = blender.meta // { mainProgram = pname; };

ah need to add rec
