From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Thu, 03 Apr 2025 13:53:44 +0000
Message-ID: <359984.rc2027053411@nixpkgs.nixlore.dev>
In-Reply-To: <359984.rc2001178033@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.rc2001178033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r2027053411
X-GitHub-Login: katexochen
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

@nbraud looking at the code now, I think my suggestion doesn't make any sense as this throw is never triggered? The way I understand it, if now newScope is passed we will not use nested scopes, so there is no point of providing a default for newScope.
