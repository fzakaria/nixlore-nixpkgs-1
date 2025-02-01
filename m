From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] privatebin: 1.7.5 -> 1.7.6 and refactor
Date: Sat, 01 Feb 2025 19:24:04 +0000
Message-ID: <378559.rc1938330564@nixpkgs.nixlore.dev>
In-Reply-To: <378559.patch.eaebf07e0329@nixpkgs.nixlore.dev>
References: <378559@nixpkgs.nixlore.dev> <378559.patch.eaebf07e0329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378559#discussion_r1938330564
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/privatebin/package.nix b/pkgs/by-name/pr/privatebin/package.nix
> @@ -22,13 +24,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
>    meta = {
>      changelog = "https://github.com/PrivateBin/PrivateBin/releases/tag/${finalAttrs.version}";
>      description = "Minimalist, open source online pastebin where the server has zero knowledge of pasted data.";
>      homepage = "https://privatebin.info";
> -    license = lib.licenses.gpl2;
> -    maintainers = [ lib.maintainers.savyajha ];
> +    license = lib.licenses.gpl2Only;

The license of `privatebin` seems to be `zlib`. Additionally I think GPLv2, MIT, BSD3, Apache 2 and CC-BY should be included because the dependencies are directly included in the repo and this package.
https://github.com/PrivateBin/PrivateBin/blob/master/LICENSE.md
