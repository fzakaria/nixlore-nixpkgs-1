From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos-rebuild-ng: change copy closure logic when copying from_host -> to_host
Date: Thu, 12 Dec 2024 21:15:27 +0000
Message-ID: <364698.rc1882895401@nixpkgs.nixlore.dev>
In-Reply-To: <364698.patch.abda7147ff53@nixpkgs.nixlore.dev>
References: <364698@nixpkgs.nixlore.dev> <364698.patch.abda7147ff53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364698#discussion_r1882895401
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -19,6 +19,11 @@
>  }:
>  let
>    executable = if withNgSuffix then "nixos-rebuild-ng" else "nixos-rebuild";
> +  # This version is kind of arbitrary, we use some features that were
> +  # implemented in newer versions of Nix, but not necessary 2.18.
> +  # However, Lix is a fork of Nix 2.18, so this looks like a good version
> +  # to cut specific functionality.
> +  withNix218 = lib.versionAtLeast nix.version "2.18";

Lix identifies itself as 2.90/2.91, so it should work here.
