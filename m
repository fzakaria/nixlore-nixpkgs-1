From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nhentai: remove link to adult content
Date: Sat, 17 Feb 2024 02:03:53 +0000
Message-ID: <289418.rc1493127651@nixpkgs.nixlore.dev>
In-Reply-To: <289418.rc1493126464@nixpkgs.nixlore.dev>
References: <289418@nixpkgs.nixlore.dev> <289418.rc1493126464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289418#discussion_r1493127651
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
> @@ -29,7 +29,10 @@ python3Packages.buildPythonApplication rec {
> 
>    meta = {
>      homepage = "https://github.com/RicterZ/nhentai";
> -    description = "nHentai is a CLI tool for downloading doujinshi from <http://nhentai.net>";
> +    description = ''
> +      **18+** | this software is used for adult content.
> +      nHentai is a CLI tool for downloading doujinshi
> +    '';

I don't expect all those who are most likely to want to avoid such content would understand the meaning of "Hentai" here, similarly "for downloading doujinshi" is not explicitly adult content focused, from what i can tell it just means self published print.

I do agree that this is use of `meta.description` is not great, I'm just otherwise unsure how to approach it and leaving it without some clear disclaimer feels like a bad idea.

maybe it'd be best to make it clear in purpose? appending something along the longs of "from adult site(s)"

happy to remove the disclaimer part of this PR as the first goal in mind was to get rid of that link.
