From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] equicord: 1.10.6 -> 1.10.8; add update script
Date: Fri, 20 Dec 2024 07:44:46 +0000
Message-ID: <364064.rc1893583818@nixpkgs.nixlore.dev>
In-Reply-To: <364064.rc1893521470@nixpkgs.nixlore.dev>
References: <364064@nixpkgs.nixlore.dev> <364064.rc1893521470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364064#discussion_r1893583818
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
> @@ -9,13 +9,13 @@
> [...]
> +  version = "1.10.8";
>  
>    src = fetchFromGitHub {
>      owner = "Equicord";
>      repo = "Equicord";
> -    rev = "935a5eaf6e5894294ec45ec540e9ecb07e850de0";
> -    hash = "sha256-dfOzASBP0dEArJXuddLfPLZ7IcsEfKll+ju1jcHarNk=";
> +    rev = "refs/tags/v${finalAttrs.version}";

As noted in the PR description, using `tag` breaks `env.EQUICORD_HASH = "${finalAttrs.src.tag}"`

I might be missing something, but building with tag will result in:

```bash
error: attribute 'tag' missing
       at /nix/store/00i5cbz0ww2grlv0q9rmyl4s62p95ay1-source/pkgs/by-name/eq/equicord/package.nix:35:24:
           34|     EQUICORD_REMOTE = "${finalAttrs.src.owner}/${finalAttrs.src.repo}";
           35|     EQUICORD_HASH = "${finalAttrs.src.tag}";
             |                        ^
           36|   };
```
