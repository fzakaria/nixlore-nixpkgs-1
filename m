From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Fri, 23 May 2025 12:07:15 +0000
Message-ID: <407920.c2904211453@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2904211453
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, I can fix this omnigres build failure with:
> 
> ```diff
>         pathsToLink = [
>           "/"
>           "/bin"
> +          "/share/postgresql/timezonesets"
> +          "/share/postgresql/tsearch_data"
>         ];
> ```
> 
> Thus, the reason for the failure seems to be that Omnigres' build system assume that it can just copy SHAREDIR (`.../share/postgresql`) to a temporary folder. But in our case, the subfolders like `.../timezonesets` and `.../tsearch_data` are actually **symlinks** into the nix store. Thus, the build system can then not create its own files in those directories.
> 
> So what upstream should really be doing is:
> 
> * Create the directory structure it needs, and then
> * Copy all the files in there
> 
> (and avoid copying directories)
> 
> Or alternatively, it should treat symlinks correctly... although the code looks like it already intends to do so:
> 
> https://github.com/omnigres/omnigres/blob/91c1075fea15b76f0e3ba7b57e5261323fb7c872/cmake/PostgreSQLExtension.cmake#L234C66-L234C86

I wonder if it makes sense putting these symlinks in the `omnigres` derivation while the build changes are not in the main branch of omnigres.
