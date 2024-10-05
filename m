From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icu76: init at 76.1rc
Date: Sat, 05 Oct 2024 16:06:54 +0000
Message-ID: <345784.rc1788639045@nixpkgs.nixlore.dev>
In-Reply-To: <345784.patch.ab3e98d6b72c@nixpkgs.nixlore.dev>
References: <345784@nixpkgs.nixlore.dev> <345784.patch.ab3e98d6b72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345784#discussion_r1788639045
X-GitHub-Login: SuperSandro2000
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

```suggestion
  release = lib.replaceStrings [ "1" ] [ "" ]
    (if lib.hasSuffix "rc" version then (lib.replaceStrings [ "." ] [ "-" ] version) else lib.id);
```
