From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 31 May 2025 00:01:12 +0000
Message-ID: <379731.rc2116880919@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.faed89ee7715@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.faed89ee7715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2116880919
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
> @@ -378,7 +374,7 @@ in
>        services.gnome.gnome-user-share.enable = mkDefault true;
>        services.gnome.rygel.enable = mkDefault true;
>        services.gvfs.enable = true;
> -      services.system-config-printer.enable = (lib.mkIf config.services.printing.enable (mkDefault true));
> +      services.system-config-printer.enable = lib.mkIf config.services.printing.enable (mkDefault true);

Good change but unrelated.

How are you formatting? Ideally you should use nixpkgs' treefmt:

```
nix-shell --run treefmt
```
