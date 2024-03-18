From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Mon, 18 Mar 2024 16:09:41 +0000
Message-ID: <295946.rc1528853223@nixpkgs.nixlore.dev>
In-Reply-To: <295946.patch.9fff4c894943@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev> <295946.patch.9fff4c894943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#discussion_r1528853223
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
> @@ -7,17 +7,40 @@
>  # - zero or more directories. For example, "a/**/b" matches "a/b",
>  # - "a/x/b", "a/x/y/b" and so on.
>  
> -with builtins;
> -
>  let
> +  inherit (builtins) filterSource;

Here's an example of a builtin that's not exported from `lib` anywhere.
