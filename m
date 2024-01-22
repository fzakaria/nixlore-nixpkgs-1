From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: clarify guidelines for `meta.mainProgram`
Date: Mon, 22 Jan 2024 16:40:06 +0000
Message-ID: <281490.rc1462125703@nixpkgs.nixlore.dev>
In-Reply-To: <281490.patch.6e5e33968095@nixpkgs.nixlore.dev>
References: <281490@nixpkgs.nixlore.dev> <281490.patch.6e5e33968095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281490#discussion_r1462125703
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -384,7 +384,13 @@ All versions of a package _must_ be included in `all-packages.nix` to make sure
>  * `meta.license` must be set and match the upstream license.
>    * If there is no upstream license, `meta.license` should default to `lib.licenses.unfree`.
>    * If in doubt, try to contact the upstream developers for clarification.
> -* `meta.mainProgram` must be set when appropriate.
> +* `meta.mainProgram` must be set when there is any main executable for the package in `$bin/bin` or `$out/bin`. Set it to a string naming the executable in that directory.

I find it a bit confusing or even unhelpful to define a the meaning of a composite word using just the words its made of or direct synonyms thereof.

A user coming to this doc is likely to look for guidance what exactly "main program" means and what it doesn't.

What do you think of something like this?

```Suggestion
* `meta.mainProgram` must be set to the executable name of the program which facilitates the primary function or purpose of the package. Set it to the executable name found in `$bin/bin/` or `$out/bin/`.  
  If there is no one program which represents the package's primary function (i.e. there are multiple or none), do not set this value. 
```
