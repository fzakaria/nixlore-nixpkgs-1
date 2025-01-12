From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Sun, 12 Jan 2025 12:47:52 +0000
Message-ID: <359984.rc1912444175@nixpkgs.nixlore.dev>
In-Reply-To: <359984.rc1912429551@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.rc1912429551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1912444175
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -372,46 +393,100 @@ in
> [...]
> +              directory = path;
> +            });
> +          } else if type == "regular" && hasSuffix ".nix" name then {
> +            # call .nix files
> +            "${removeSuffix ".nix" name}" = callPackage path {};
> +          } else if type == "regular" then {
> +            # ignore non-nix files
> +          } else throw ''

Sure! FWIW, that was part of the original behaviour, since nixlang code cannot distinguish symlinks pointing to files or directories.
