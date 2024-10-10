From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icu76: init at 76.1rc
Date: Thu, 10 Oct 2024 03:31:10 +0000
Message-ID: <345784.rc1794565154@nixpkgs.nixlore.dev>
In-Reply-To: <345784.rc1788639045@nixpkgs.nixlore.dev>
References: <345784@nixpkgs.nixlore.dev> <345784.rc1788639045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345784#discussion_r1794565154
X-GitHub-Login: afh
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

Correct, @7c6f434c, given that icu is such a "low-level" package and updating the default icu pckage is likely going to cause a mass-rebuild I wanted to get a head start on the upcoming version.

I'll have a look at previous rc releases to see whether the diverge in the same manner from the official releases.
