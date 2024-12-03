From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 03 Dec 2024 15:13:31 +0000
Message-ID: <320783.rc1867914712@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1653078364@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1653078364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1867914712
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-make.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-make.json
> @@ -1,7 +1,7 @@
>  {
>    "url": "https://github.com/alemuller/tree-sitter-make",
>    "rev": "a4b9187417d6be349ee5fd4b6e77b4172c6827dd",
> -  "date": "2021-12-16T17:14:17+00:00",
> +  "date": "2021-12-16T17:14:17Z",

Hi, looking at this. 

The date is generated from this [line](https://github.com/NixOS/nixpkgs/blob/7f2dd685928306ea256657c56043d3af6396d9e7/pkgs/build-support/fetchgit/nix-prefetch-git#L325C4-L325C75) which is used in the update script to get data.

However, it seems to be caused by the version of git:

```bash
$ git clone git@github.com:alemuller/tree-sitter-make.git
$ cd tree-sitter-make

$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/24.05.tar.gz -p git
$ git --version
> git version 2.44.1
$ git show -1 --no-patch --pretty=%cI a4b9187
> 2021-12-16T17:14:17+00:00

$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/24.11.tar.gz -p git
$ git --version
> git version 2.47.0
$ git show -1 --no-patch --pretty=%cI a4b9187
2021-12-16T17:14:17Z 
```
