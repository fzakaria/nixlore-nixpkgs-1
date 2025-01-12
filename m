From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Sun, 12 Jan 2025 10:03:51 +0000
Message-ID: <359984.rc1912413025@nixpkgs.nixlore.dev>
In-Reply-To: <359984.rc1902088155@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.rc1902088155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1912413025
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -372,46 +393,100 @@ in
> [...]
>      {
>        callPackage,
> +      newScope ? throw "lib.packagesFromDirectoryRecursive: newScope wasn't passed in args",
>        directory,
> -      ...
> -    }:
> +      # recurseIntoDirectory can modify the function used when processing directory entries
> +      #  and recurseArgs can (optionally) hold data for its use ; see nixdoc above

I didn't write “comment,” as it's ambiguous and there are other source-only comments between there and the documentation.  I'd put “see function documentation,” which is both unambiguous and avoids saying “nixdoc.”
