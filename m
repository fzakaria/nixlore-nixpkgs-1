From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: add desktop icon
Date: Fri, 26 Jan 2024 21:49:46 +0000
Message-ID: <284080.rc1468179975@nixpkgs.nixlore.dev>
In-Reply-To: <284080.patch.555fd3010022@nixpkgs.nixlore.dev>
References: <284080@nixpkgs.nixlore.dev> <284080.patch.555fd3010022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284080#discussion_r1468179975
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
> @@ -144,6 +145,23 @@ in stdenv.mkDerivation rec {
> [...]
> +      name = "NetHack";
> +      exec =
> +         if x11Mode then
> +           "nethack-x11"
> +         else if qtMode then
> +           "nethack-qt"
> +         else
> +           "nethack";

How about this?
```suggestion
         if x11Mode then "nethack-x11"
         else if qtMode then "nethack-qt"
         else "nethack";
```
