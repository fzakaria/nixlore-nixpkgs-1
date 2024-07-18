From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musl: 1.2.3 -> 1.2.5
Date: Thu, 18 Jul 2024 11:34:48 +0000
Message-ID: <328072.rc1682687217@nixpkgs.nixlore.dev>
In-Reply-To: <328072.rc1682423278@nixpkgs.nixlore.dev>
References: <328072@nixpkgs.nixlore.dev> <328072.rc1682423278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328072#discussion_r1682687217
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +  linuxHeaders,
> +  stdenv,
> +  # Boolean flags
> +  hasLinuxHeaders ? true,
> +  useBSDCompatHeaders ? true,
> +}:
> +let
> +  _sources = callPackage ./sources.nix { };

Well, `_source` is because I wanted that `source` could be passed as argument; however it can clash with users of third-party overlays that define `source`.

It happened when I did similar thing at nv-codec-headers:

https://github.com/NixOS/nixpkgs/pull/325517
