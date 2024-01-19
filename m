From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: 0.14.171 -> 0.14.175
Date: Fri, 19 Jan 2024 00:14:24 +0000
Message-ID: <278460.rc1458122078@nixpkgs.nixlore.dev>
In-Reply-To: <278460.rc1458121165@nixpkgs.nixlore.dev>
References: <278460@nixpkgs.nixlore.dev> <278460.rc1458121165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278460#discussion_r1458122078
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
> @@ -6,20 +6,27 @@
>  , tigerbeetle
>  , nix-update-script
>  }:
> +let
> +  # Read [these comments](pkgs/development/compilers/zig/hook.nix#L12-L30) on the default Zig flags, and the associated links. tigerbeetle stopped exposing the `-Doptimize` build flag, so we can't use the default Nixpkgs zig hook as-is. tigerbeetle only exposes a boolean `-Drelease` flag which we'll add in the tigerbeetle derivation in this file.

reading the PR comment I'd say no.
https://github.com/tigerbeetle/tigerbeetle/pull/1362
