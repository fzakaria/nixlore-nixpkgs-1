From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Thu, 28 Nov 2024 22:27:59 +0000
Message-ID: <359984.rc1862729349@nixpkgs.nixlore.dev>
In-Reply-To: <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1862729349
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -358,54 +367,38 @@ in
>      {
>        callPackage,
>        directory,
> +      recurseIntoDirectory ? lib.id,

Is `id` the correct default value?

It matches the current behaviour, but `f: args: lib.recurseIntoAttrs (f args)` (applying `lib.recurseIntoAttrs` when recursing into a directory) would better align with `nixpkgs` conventions, and ensure the various tools which honor the `recurseForDerivations` attribute, behave properly.
