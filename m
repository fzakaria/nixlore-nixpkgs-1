From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundletool: moved to by-name and modernized derivation
Date: Fri, 04 Oct 2024 15:44:14 +0000
Message-ID: <346159.rc1787907115@nixpkgs.nixlore.dev>
In-Reply-To: <346159.rc1787855465@nixpkgs.nixlore.dev>
References: <346159@nixpkgs.nixlore.dev> <346159.rc1787855465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346159#discussion_r1787907115
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bundletool/package.nix b/pkgs/by-name/bu/bundletool/package.nix
> @@ -1,8 +1,17 @@
> [...]
> +}:
>  
> -stdenvNoCC.mkDerivation rec {
> -  pname = "bundletool";
> +let
>    version = "1.17.1";
> +in
> +stdenvNoCC.mkDerivation {

Thanks for teaching me. I'll use the `finalAttrs` pattern when I can.
