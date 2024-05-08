From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Wed, 08 May 2024 13:32:59 +0000
Message-ID: <263048.rc1594040803@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1423847935@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1423847935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1594040803
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/unstable.nix b/pkgs/development/libraries/rapidjson/unstable.nix
> @@ -1,50 +1,82 @@
> [...]
>  
>    meta = with lib; {
>      description = "Fast JSON parser/generator for C++ with both SAX/DOM style API";
>      homepage = "http://rapidjson.org/";
>      license = licenses.mit;
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ Madouura ];
> +    broken = (cxxStandard != "11" && cxxStandard != "17");

> A comment explaining what is broken would have been nice.

This `broken` was removed.
