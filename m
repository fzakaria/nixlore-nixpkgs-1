From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 19 Dec 2023 01:28:26 +0000
Message-ID: <270537.rc1430807600@nixpkgs.nixlore.dev>
In-Reply-To: <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1430807600
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -154,4 +165,147 @@ in
> [...]
> +          name = basename;
> +          value = packagesFromDirectory path;
> +        }
> +        else
> +        throw
> +          ''
> +            lib.filesystem.packagesFromDirectoryRecursive: Unsupported file type ${type} at path ${toString subdirectory}
> +          '';

I wonder if this is actually worth having now, because it only occurs when you have a `.nix` entry that's neither a directory nor a regular file. All that's left is either symlinks, which would be okay to use, or unknown filetypes such as `mkfifo`s, in which case the user probably knows what they're doing (and one can totally read Nix from a `mkfifo`!).

This then allows some code simplification, also making it mirror the above `directoryEntryIsPackage`:

```suggestion
        if type == "directory" then
          {
            name = basename;
            value = packagesFromDirectory path;
          }
        else
          {
            name = removeSuffix ".nix" basename;
            value = callPackage path { };
          };
```

(also I'm suggesting a different formatting here according to https://github.com/NixOS/rfcs/pull/166 :smile:)

Then you could even add a symlink to the test case.
