From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 19 Dec 2023 17:34:34 +0000
Message-ID: <270537.rc1431737607@nixpkgs.nixlore.dev>
In-Reply-To: <270537.rc1430807600@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.rc1430807600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1431737607
X-GitHub-Login: 9999years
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

I tried this, but because Nix can't differentiate between symlinks to files and symlinks to directories, the behavior was pretty confusing -- symlinks to individual nix files worked fine, but directories didn't show up at all.
