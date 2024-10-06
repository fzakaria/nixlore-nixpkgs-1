From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icu76: init at 76.1rc
Date: Sun, 06 Oct 2024 13:59:05 +0000
Message-ID: <345784.rc1789099526@nixpkgs.nixlore.dev>
In-Reply-To: <345784.rc1788639045@nixpkgs.nixlore.dev>
References: <345784@nixpkgs.nixlore.dev> <345784.rc1788639045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345784#discussion_r1789099526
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

Thanks, @SuperSandro2000, my intent was to keep this PR open until the final release is published and then remove the commit that allows to build rc, unless of course this seems useful for nixpkgs.
What are your thoughts on this?
