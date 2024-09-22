From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: Don't propagate $TZDIR into sandbox
Date: Sun, 22 Sep 2024 17:06:04 +0000
Message-ID: <343704.rc1770595678@nixpkgs.nixlore.dev>
In-Reply-To: <343704.rc1770557366@nixpkgs.nixlore.dev>
References: <343704@nixpkgs.nixlore.dev> <343704.rc1770557366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343704#discussion_r1770595678
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -122,21 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://github.com/NixOS/nixpkgs/issues/119433
>      ./fix-fonts-icons.patch
>  
> -    # TODO: Remove when updating to 1.16

I have used getchoo's branch so it has been the right branch. But you were right when I set TZDIR like

`TZDIR=/tmp/zoneinfo  ./result/bin/flatpak   run tv.kodi.Kodi &` 

I can see my own contents under /usr/share/zoneinfo. So the Flatpak fix has an effect. I will put it back in
