From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix blender wrapper mainProgram
Date: Tue, 21 Nov 2023 07:03:24 +0000
Message-ID: <268003.rc1400107058@nixpkgs.nixlore.dev>
In-Reply-To: <268003.patch.d559c06f39e1@nixpkgs.nixlore.dev>
References: <268003@nixpkgs.nixlore.dev> <268003.patch.d559c06f39e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268003#discussion_r1400107058
X-GitHub-Login: veprbl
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

I'm confused. How does this evaluate? There is no `pname` in scope, you'd needed to reference it as `finalAttrs.finalPackage.pname` or add `rec`/`with finalAttrs;` to make it work.
