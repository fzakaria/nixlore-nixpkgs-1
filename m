From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: Add package warnings
Date: Sat, 31 Aug 2024 19:35:38 +0000
Message-ID: <338267.rc1739910237@nixpkgs.nixlore.dev>
In-Reply-To: <338267.rc1737464879@nixpkgs.nixlore.dev>
References: <338267@nixpkgs.nixlore.dev> <338267.rc1737464879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338267#discussion_r1739910237
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -312,17 +379,84 @@ let
>      badPlatforms = platforms;
>    };
>  
> -  checkMetaAttr = k: v:
> -    if metaTypes?${k} then
> -      if typeCheck metaTypes.${k} v then
> +  # Type of a meta.problems.* value
> +  problemTypes = with lib.types; {

@adisbladis
I should add to `meta-types.nix` something like this, would this be alright :
```nix
enum = values: assert isList values && all isString values; {
  name = "enum<${concatStringsSep "," values}>";
  verify = v: isString v && any (value: v == value) values;
};
```
And add a `let/in` statement for the `problemTypes` to remove the `lib.types`
