From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: fix Darwin build
Date: Sun, 07 Jan 2024 23:40:20 +0000
Message-ID: <276944.rc1444094425@nixpkgs.nixlore.dev>
In-Reply-To: <276944.rc1439076592@nixpkgs.nixlore.dev>
References: <276944@nixpkgs.nixlore.dev> <276944.rc1439076592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276944#discussion_r1444094425
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -57,6 +58,39 @@ stdenv.mkDerivation (finalAttrs: {
>        hash = "sha256-WtTVSWWSlfXrdPVsnlDe4P5K/Fnj4QsOzx3Wo/Kusmg=";
>        includes = [ "src/gui/meson.build" ];
>      })
> +  ]
> +  # Pagesize detection via syscall; remove when next stable version arrives
> +  ++ [
> +    (fetchpatch {
> +      # Added as a parent commit of 7e20f6e

It is just an explaining comment, and it will be removed in the next release anyway.
