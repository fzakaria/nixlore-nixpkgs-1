From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icu76: init at 76.1rc
Date: Fri, 11 Oct 2024 06:17:07 +0000
Message-ID: <345784.rc1796472224@nixpkgs.nixlore.dev>
In-Reply-To: <345784.rc1788639045@nixpkgs.nixlore.dev>
References: <345784@nixpkgs.nixlore.dev> <345784.rc1788639045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345784#discussion_r1796472224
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

Except for the tags `icu4j-cldr-1-9-rc` and `release-64-2-rc` tags for icu release candidates do not contain a "minor" version (see below).
If folks see value in adding support for icu rc releases to the nixpkgs I'm happy to clean up this PR.

What are your thoughts on this @7c6f434c and @SuperSandro2000?

icu rc tags
```sh
curl https://api.github.com/repos/unicode-org/icu/git/refs/tags \
  | jq .[].ref \
  | sed -e 's@refs/tags/@@' \
  | sort -V \
  | ag 'rc$'
icu4j-cldr-1-9-rc
icu4j-release-49-rc
icu4j-release-50-rc
icu4j-release-51-rc
icu4j-release-52-rc
icu4j-release-53-rc
icu4j-release-54-rc
icu4j-release-55-rc
icu4j-release-56-rc
icu4j-release-57-rc
icu4j-release-58-rc
icu-release-49-rc
icu-release-50-rc
icu-release-51-rc
icu-release-52-rc
icu-release-53-rc
icu-release-54-rc
icu-release-55-rc
icu-release-56-rc
icu-release-57-rc
icu-release-58-rc
release-59-rc
release-60-rc
release-61-rc
release-62-rc
release-63-rc
release-64-2-rc
release-64-rc
release-65-rc
release-66-rc
release-67-rc
release-68-rc
release-69-rc
release-70-rc
release-71-rc
release-72-rc
release-73-rc
release-74-rc
release-75-rc
release-76-rc
```
