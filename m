From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Tue, 03 Dec 2024 14:24:43 +0000
Message-ID: <359984.rc1867818808@nixpkgs.nixlore.dev>
In-Reply-To: <359984.rc1866812376@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.rc1866812376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1867818808
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -361,32 +360,49 @@ in
> [...]
> +        if args ? newScope then
> +          # when `newScope` is provided, create a new scope when recursing into a directory (incl. the top one)
> +          f: { newScope, ... }@args:
> +            lib.recurseIntoAttrs (lib.makeScope newScope (self:
> +              f (args // {
> +                inherit (self) callPackage newScope;
> +              })
> +            ))

@9999years are the new comments in cbc677ab327a helpful?
