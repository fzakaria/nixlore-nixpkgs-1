From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nhentai: remove link to adult content
Date: Sat, 17 Feb 2024 01:58:26 +0000
Message-ID: <289418.rc1493126464@nixpkgs.nixlore.dev>
In-Reply-To: <289418.patch.d7cfbcb37a32@nixpkgs.nixlore.dev>
References: <289418@nixpkgs.nixlore.dev> <289418.patch.d7cfbcb37a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289418#discussion_r1493126464
X-GitHub-Login: mweinelt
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

I'm fine with dropping the link. We shouldn't be linking to explicit content and could make a rule out of that.

Polluting `meta.description` like that however is not appreciated. It is not like the description is trying to cover up, what the software is supposed to accomplish. And if users don't understand what it does, why are they installing it in the first place?
