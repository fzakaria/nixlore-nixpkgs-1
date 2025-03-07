From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.23.16 -> 0.23.17
Date: Fri, 07 Mar 2025 21:13:19 +0000
Message-ID: <388008.rc1985717930@nixpkgs.nixlore.dev>
In-Reply-To: <388008.rc1985716967@nixpkgs.nixlore.dev>
References: <388008@nixpkgs.nixlore.dev> <388008.rc1985716967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388008#discussion_r1985717930
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -201,15 +202,25 @@ let
> [...]
>  
> +      patches = [
> +        # Revert of https://github.com/MusicPlayerDaemon/MPD/commit/0aeda01ba6d22a8d9fc583faa67ffc6473869a43
> +        # We use a yajl fork that fixed this issue in the pkg-config manifest
> +        (fetchpatch2 {
> +          name = "revert-yajl-include-fix.patch";
> +          url = "https://github.com/Scrumplex/MPD/commit/2ab91042ad702f859fb51f7c914556c9c07c620d.diff";
> +          hash = "sha256-I933Qt1uBqhIHxxwxag2uX1JyxHYcANFJ/9jD6Ylj4I=";

I wasn't aware of that attribute! :O
