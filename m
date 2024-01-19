From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunvox: 2.1c -> 2.1.1c
Date: Fri, 19 Jan 2024 12:55:00 +0000
Message-ID: <271789.rc1458964150@nixpkgs.nixlore.dev>
In-Reply-To: <271789.rc1455904925@nixpkgs.nixlore.dev>
References: <271789@nixpkgs.nixlore.dev> <271789.rc1455904925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271789#discussion_r1458964150
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sunvox/default.nix b/pkgs/applications/audio/sunvox/default.nix
> @@ -13,11 +13,14 @@ let
> [...]
> +  version = "2.1.1c";
>  
>    src = fetchurl {
> -    url = "https://www.warmplace.ru/soft/sunvox/sunvox-${version}.zip";
> -    sha256 = "sha256-yPVcbtlAVbO9uMsFlfZ51T408hA1VPJAI+R+Jdjcyjw=";
> +    urls = [
> +      "https://www.warmplace.ru/soft/sunvox/sunvox-${version}.zip"
> +      "https://web.archive.org/web/20231204012052/https://www.warmplace.ru/soft/sunvox/sunvox-2.1.1c.zip"

The upstream download is noticeably faster, and going archive-only would still require updating the link every time.

Since the archive link is sandwiched between `version` and `src.sha256`, it should be visible in diffs. And the hardcoded version in the URL should stick out to reviewers when it hasn't been updated. We could also add a comment above the version, to remind ppl that the archive url needs to be updated.
