From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: build pyzfs Python module
Date: Thu, 30 Apr 2026 15:09:51 +0000
Message-ID: <293135.rc3168923803@nixpkgs.nixlore.dev>
In-Reply-To: <293135.patch.fe0f5b9b95dc@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev> <293135.patch.fe0f5b9b95dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135#discussion_r3168923803
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -17,6 +17,7 @@ let
>        zlib,
>        libuuid,
>        python3,
> +      python3Packages,

If we're adding python3Packages, we should use it for python itself. e.g. drop the `python3` argument above this one, and replace references to it to `python3Packages.python`.
