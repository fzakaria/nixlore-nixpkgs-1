From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Sun, 01 Dec 2024 10:57:00 +0000
Message-ID: <270537.rc1864823155@nixpkgs.nixlore.dev>
In-Reply-To: <270537.rc1414699234@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.rc1414699234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1864823155
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -154,4 +166,162 @@ in
> [...]
> +    Type:
> +      packagesFromDirectory :: (Path -> AttrSet -> Package) -> Path -> AttrSet
> +  */
> +  packagesFromDirectory =
> +    # `pkgs.callPackage`
> +    callPackage:
> +    # The directory to read package files from
> +    directory:

I was more trying to ask if I was missing some part of the reasoning behind accepting `...`  :sweat_smile: 

If I accidentally convinced you that dropping `...` would be preferable, should I do it as part of #359984 ?
It compounds the issue, by giving a usecase for putting extra parameters (used by `recurseIntoDirectory` rather than `packagesFromDirectoryRecursive` itself)
