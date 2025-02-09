From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 21.03 -> 23.03
Date: Sun, 09 Feb 2025 12:54:31 +0000
Message-ID: <375033.rc1948095535@nixpkgs.nixlore.dev>
In-Reply-To: <375033.patch.45869faf89fb@nixpkgs.nixlore.dev>
References: <375033@nixpkgs.nixlore.dev> <375033.patch.45869faf89fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375033#discussion_r1948095535
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/leocad/default.nix b/pkgs/applications/graphics/leocad/default.nix
> @@ -1,44 +1,52 @@
> [...]
> +  version = "23.03";
>  
>    src = fetchFromGitHub {
>      owner = "leozide";
> -    repo = "leocad";
> -    rev = "v${version}";
> -    sha256 = "1ifbxngkbmg6d8vv08amxbnfvlyjdwzykrjp98lbwvgb0b843ygq";
> +    repo = finalAttrs.pname;

Referring to pname like that is certainly wrong.

What if you wanted to rename the package, because you created a custom overlayed version of it? Suddenly.. the source would not be found anymore.

"reusing the same string" is not the right concept for when to use `pname`. The upstream repo has a fixed name.

```suggestion
    repo = "leocad";
```
