From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-media-player: drop
Date: Tue, 27 May 2025 21:18:38 +0000
Message-ID: <400667.rc2110285762@nixpkgs.nixlore.dev>
In-Reply-To: <400667.patch.3ab8e5826621@nixpkgs.nixlore.dev>
References: <400667@nixpkgs.nixlore.dev> <400667.patch.3ab8e5826621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400667#discussion_r2110285762
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1397,6 +1397,7 @@ mapAliases {
>    pipewire-media-session = throw "pipewire-media-session is no longer maintained and has been removed. Please use Wireplumber instead.";
>    platypus = throw "platypus is unmaintained and has not merged Python3 support"; # Added 2025-03-20
>    pleroma-otp = throw "'pleroma-otp' has been renamed to/replaced by 'pleroma'"; # Converted to throw 2024-10-17
> +  plex-media-player = plex-desktop;

I don't think we should just silently install a different project for the users. It's better to throw and inform them that they can use it as a replacement.
```suggestion
  plex-media-player = throw "'plex-media-player' has been removed due to project discontinuation, the new official client is accessible as 'plex-desktop'";
```
