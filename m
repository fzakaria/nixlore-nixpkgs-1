From: "dje4321" <dje4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fprintd: add elanmoc2 support
Date: Sun, 16 Mar 2025 06:03:59 +0000
Message-ID: <363609.rc1997493888@nixpkgs.nixlore.dev>
In-Reply-To: <363609.patch.780f2002ebe8@nixpkgs.nixlore.dev>
References: <363609@nixpkgs.nixlore.dev> <363609.patch.780f2002ebe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363609#discussion_r1997493888
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
> @@ -1,14 +1,29 @@
> [...]
>    fprintdPkg = if cfg.tod.enable then pkgs.fprintd-tod else pkgs.fprintd;
>  
> -in
> +  # Overlay to support elanmoc2 if enabled
> +  myOverlay = final: prev: {
> +    libfprint = prev.libfprint.overrideAttrs (old: {
> +      src = builtins.fetchGit {
> +        url = "https://gitlab.freedesktop.org/depau/libfprint.git";

depau/libfprint:elanmoc2 is no longer buildable due to recent libfprint updates. The driver will need to be updated to be atleast 1.94.9 (currently 1.94.7) compatible for use with the latest version of fprintd
