From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icu76: init at 76.1rc
Date: Sun, 06 Oct 2024 23:01:52 +0000
Message-ID: <345784.rc1789288901@nixpkgs.nixlore.dev>
In-Reply-To: <345784.rc1788639045@nixpkgs.nixlore.dev>
References: <345784@nixpkgs.nixlore.dev> <345784.rc1788639045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345784#discussion_r1789288901
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
> @@ -8,9 +8,13 @@ let
>  
>    pname = "icu4c";
>  
> +  release = if lib.hasSuffix "rc" version
> +            then "${lib.replaceStrings [ "1" ] [ "" ] (lib.replaceStrings [ "." ] [ "-" ] version)}"
> +            else "${lib.replaceStrings [ "." ] [ "-" ] version}";

I think the question is what is the motivation to open the PR based on an RC. To get ofBorg builds? That sounds like a repeatable motivation, so maybe the -rc handling changes can be merged if you are interested in opening such RC-based PRs in the future.
