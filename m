From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FreeBSD: Use separate files for packages
Date: Thu, 28 Mar 2024 04:42:04 +0000
Message-ID: <299347.rc1542301223@nixpkgs.nixlore.dev>
In-Reply-To: <299347.patch.0157c5f3287d@nixpkgs.nixlore.dev>
References: <299347@nixpkgs.nixlore.dev> <299347.patch.0157c5f3287d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299347#discussion_r1542301223
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
> @@ -20,885 +17,65 @@ let
> [...]
> -    meta = with lib; {
> -      maintainers = with maintainers; [ ericson2314 ];
> -      platforms = platforms.unix;
> -      license = licenses.bsd2;
> +  f = (self: lib.packagesFromDirectoryRecursive {
> +    callPackage = self.callPackage;
> +    directory = ./by-name;
> +  } // {

This function differs somewhat substantially from how `pkgs/by-name` works:

- No sharding (wouldn't want that here though)
- Individual files are allowed too, it doesn't have to be directories like with `pkgs/by-name`. Only allowing directories was an intentional decision with `pkgs/by-name`, because it keeps it more consistent and easier to change.
- Files are allowed to refer to files outside them, unlike `pkgs/by-name` which forbids this. This doesn't have the benefit of `pkgs/by-name` self-containedness of packages
- Recursive attribute sets can be created from directories, unlike `pkgs/by-name`, which requires all attributes to be derivations. This means that it's not easily possible to act on the result, requiring hacks like `recurseIntoAttrs` and co.
- Similarly, it doesn't restrict `package.nix` to just derivations.
- And more..

While I don't think this is great, it's not necessarily a big problem here. The main point I want to make is that we shouldn't confuse `pkgs/by-name` with this function.

Because of that it might be best to at least rename this directory and add some explanation about how it's not like `pkgs/by-name`.
