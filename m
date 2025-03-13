From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fprintd: add elanmoc2 support
Date: Thu, 13 Mar 2025 07:12:28 +0000
Message-ID: <363609.rc1992913799@nixpkgs.nixlore.dev>
In-Reply-To: <363609.patch.780f2002ebe8@nixpkgs.nixlore.dev>
References: <363609@nixpkgs.nixlore.dev> <363609.patch.780f2002ebe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363609#discussion_r1992913799
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
> @@ -1,14 +1,29 @@
> [...]
> +
>    fprintdPkg = if cfg.tod.enable then pkgs.fprintd-tod else pkgs.fprintd;
>  
> -in
> +  # Overlay to support elanmoc2 if enabled
> +  myOverlay = final: prev: {
> +    libfprint = prev.libfprint.overrideAttrs (old: {
> +      src = builtins.fetchGit {

Please use pkgs.fetchGit
