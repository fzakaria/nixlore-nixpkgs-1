From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Tue, 03 Dec 2024 18:04:19 +0000
Message-ID: <359984.rc1868183370@nixpkgs.nixlore.dev>
In-Reply-To: <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1868183370
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -306,106 +309,154 @@ in
> [...]
>    */
>    packagesFromDirectoryRecursive =
> +    let
> +      inherit (lib.path) append;
> +
> +      # generate an attrset corresponding to a given directory
> +      # this function is outside `packagesFromDirectoryRecursive`'s lambda expression,
> +      #  to prevent accidentally using its parameters

```suggestion
      # Generate an attrset corresponding to a given directory.
      # This function is outside `packagesFromDirectoryRecursive`'s lambda expression
      # to prevent accidentally using its parameters.
```

Non-blocking slight reformatting. (I got this style preference from https://nedbatchelder.com/blog/201401/comments_should_be_sentences.html)
