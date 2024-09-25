From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.17.5 -> 1.18.0
Date: Wed, 25 Sep 2024 22:23:10 +0000
Message-ID: <344536.rc1776056465@nixpkgs.nixlore.dev>
In-Reply-To: <344536.patch.055a23646c7c@nixpkgs.nixlore.dev>
References: <344536@nixpkgs.nixlore.dev> <344536.patch.055a23646c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344536#discussion_r1776056465
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
> @@ -11,26 +11,26 @@
> [...]
>    };
>  
>    patchedPackageJSON = runCommand "package.json" { } ''
>      ${jq}/bin/jq '
> -      .devDependencies |= with_entries(select(.key == "glob" or .key == "jsonc-parser"))
> +      .devDependencies |= with_entries(select(.key == "glob" or .key == "jsonc-parser" or .key == "@detachhead/ts-helpers"))
>        | .scripts =  {  }
>        ' ${src}/package.json > $out

I'd like to add a line with something like 

```nix
${nodejs}/bin/npm update --package-lock
```
