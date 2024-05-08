From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Wed, 08 May 2024 01:52:03 +0000
Message-ID: <309064.rc1593283833@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1591114048@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1591114048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1593283833
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -1,35 +1,42 @@
> [...]
> +  stdenv,
> +  substituteAll,
> +  vulkan-loader,
> +  wayland,
>  }:
> -
> +let
> +  inherit (qt6)

by-name does not accept `qt6.callPackage`, only `callPackage`.

Further, to be honest I have problems with those magic `hugePackageSet.callPackage` things, they look too mysterious.
Further, what does this wrapper do that can't be done without it?

Further (I like that word!), I remember very well that some packages had `libsForQt5.callPackage` when it was otherwise not needed. `cmake` was a clear example.
