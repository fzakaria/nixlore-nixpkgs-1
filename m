From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archipelago: init at 0.5.0
Date: Sun, 14 Jul 2024 20:34:06 +0000
Message-ID: <326692.rc1677201008@nixpkgs.nixlore.dev>
In-Reply-To: <326692.rc1677195723@nixpkgs.nixlore.dev>
References: <326692@nixpkgs.nixlore.dev> <326692.rc1677195723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326692#discussion_r1677201008
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +  extraPkgs = pkgs: [
> +    pkgs.xsel
> +    pkgs.xclip
> +    pkgs.mtdev

The one issue I have with this is that for all the players that do not play minecraft, this adds an addional JDK to their environment for no reason(and JDKs are large closures, so I would like to avoid them if possible). I would be able to test adding one, and I have no reason as to why it couldn't work, I just don't want to add it for no reason, which is why I only added the core packages to make it function. Maybe it would be better having an "archipelago-minecraft" package that just overlays a JDK on this package? I could add an `extraPackages` variable to this, so a simple `overrideAttrs` call would work.
