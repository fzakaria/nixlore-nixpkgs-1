From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: 0.90.4 -> 0.94.1
Date: Wed, 16 Apr 2025 21:22:16 +0000
Message-ID: <399271.rc2047780162@nixpkgs.nixlore.dev>
In-Reply-To: <399271.patch.7e3ae9893da1@nixpkgs.nixlore.dev>
References: <399271@nixpkgs.nixlore.dev> <399271.patch.7e3ae9893da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399271#discussion_r2047780162
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cambalache/package.nix b/pkgs/by-name/ca/cambalache/package.nix
> @@ -18,21 +18,33 @@
> [...]
> +  libepoxy,
> +  wayland-scanner,
> +  wlroots_0_18,
> +  libxkbcommon,
>  }:
>  
> +let
> +  casilda = fetchFromGitLab {

Looks like this can be used like a regular package, would you mind packaging it?

https://gitlab.gnome.org/jpu/casilda

We prefer non-vendored packages where possible as, among other things, it allows performing maintenance work just once rather than in each dependent, and it requires redoing less work when it fails in the later stages of the build.
