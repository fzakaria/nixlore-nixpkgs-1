From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Mon, 24 Mar 2025 16:10:33 +0000
Message-ID: <388902.rc2010494516@nixpkgs.nixlore.dev>
In-Reply-To: <388902.patch.4bfed7f589a5@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.patch.4bfed7f589a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r2010494516
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -147,6 +155,10 @@ in
>  
>    config = lib.mkIf cfg.gdm.enable {
>  
> +    assertions = [
> +      { assertion = cfg.gdm.wayland || cfg.gdm.xorg; message = "Either the Wayland or Xorg session must be enabled."; }

CI is complaining about this formatting:

```sh
nix-shell --run 'nixfmt nixos/modules/services/x11/display-managers/gdm.nix'
```
