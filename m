From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Mon, 24 Mar 2025 14:57:16 +0000
Message-ID: <359984.rc2010352705@nixpkgs.nixlore.dev>
In-Reply-To: <359984.rc2001178033@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.rc2001178033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r2010352705
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -372,46 +369,59 @@ in
> [...]
> +          } else throw ''
> +            lib.filesystem.packagesFromDirectoryRecursive: Unsupported file type ${type} at path ${toString path}
> +          ''
> +        ) (builtins.readDir directory);
> +    in
>      {
>        callPackage,
> +      newScope ? throw "lib.packagesFromDirectoryRecursive: newScope wasn't passed in args",

Bumping :3
