From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] photoprism: 250321-57590c48b -> 250426-27ec7a128
Date: Sat, 27 Sep 2025 21:57:20 +0000
Message-ID: <407100.rc2384357870@nixpkgs.nixlore.dev>
In-Reply-To: <407100.patch.662836310db2@nixpkgs.nixlore.dev>
References: <407100@nixpkgs.nixlore.dev> <407100.patch.662836310db2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407100#discussion_r2384357870
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
> @@ -2,14 +2,24 @@
> [...]
>    vips,
> +  runCommand,
>  }:
>  
> -buildGoModule rec {
> +let
> +  # we need to copy these, to add the symlinks, so the linker actually finds these libraries
> +  libtensorflow = runCommand "libtensorflow" { } ''

is it possible to express this as a link farm? Perhaps using `symlinkJoin` with a `postBuild`?
