From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xcodes: 1.5.0 -> 1.6.0, move to `by name`, `with lib;` cleanup, RFC format
Date: Sun, 10 Nov 2024 08:42:57 +0000
Message-ID: <354932.rc1835623642@nixpkgs.nixlore.dev>
In-Reply-To: <354932.patch.eee079f7e129@nixpkgs.nixlore.dev>
References: <354932@nixpkgs.nixlore.dev> <354932.patch.eee079f7e129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354932#discussion_r1835623642
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcodes/package.nix b/pkgs/by-name/xc/xcodes/package.nix
> @@ -1,24 +1,25 @@
> [...]
> +  swiftpm,
> +  swiftpm2nix,
> +  makeWrapper,
> +  aria2,
>  }:
>  let
>    generated = swiftpm2nix.helpers ./generated;
> +  stdenv = swift.stdenv;

I’m not sure if this is any different from `swiftPackages.stdenv` but I think the latter is canonical.
