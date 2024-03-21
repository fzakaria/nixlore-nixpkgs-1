From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.mkKdeDerivation: pass pos explicitly instead of as part of meta
Date: Thu, 21 Mar 2024 18:00:02 +0000
Message-ID: <297783.rc1534392295@nixpkgs.nixlore.dev>
In-Reply-To: <297783.patch.7664d1b69820@nixpkgs.nixlore.dev>
References: <297783@nixpkgs.nixlore.dev> <297783.patch.7664d1b69820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297783#discussion_r1534392295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
> @@ -112,16 +112,15 @@ in
> [...]
>        platforms = lib.platforms.linux ++ lib.platforms.freebsd;
> -      position = "${pos.file}:${toString pos.line}";
>      } // (args.meta or { });
> +
> +    pos = builtins.unsafeGetAttrPos "pname" args;
>    in
> -    stdenv.mkDerivation (defaultArgs // cleanArgs // { inherit meta; })
> +    stdenv.mkDerivation (defaultArgs // cleanArgs // { inherit meta pos; })

Didn't know that you could put pos here.
