From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: Don't propagate $TZDIR into sandbox
Date: Sun, 22 Sep 2024 13:38:09 +0000
Message-ID: <343704.rc1770557366@nixpkgs.nixlore.dev>
In-Reply-To: <343704@nixpkgs.nixlore.dev>
References: <343704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343704#discussion_r1770557366
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -122,21 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://github.com/NixOS/nixpkgs/issues/119433
>      ./fix-fonts-icons.patch
>  
> -    # TODO: Remove when updating to 1.16

These patches should be kept, IMO, to bind mount the tzdata from host. Just blacklisting the `TZDIR` should be sufficient. Ideally, that would be done upstream.
