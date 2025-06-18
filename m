From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic: add orca (screen reader) support
Date: Wed, 18 Jun 2025 19:08:42 +0000
Message-ID: <417847.rc2155303261@nixpkgs.nixlore.dev>
In-Reply-To: <417847.patch.4b3f38fb7708@nixpkgs.nixlore.dev>
References: <417847@nixpkgs.nixlore.dev> <417847.patch.4b3f38fb7708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417847#discussion_r2155303261
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -162,6 +162,7 @@ in
>      services.avahi.enable = lib.mkDefault true;
>      services.gnome.gnome-keyring.enable = lib.mkDefault true;
>      services.gvfs.enable = lib.mkDefault true;
> +    services.orca.enable = lib.mkDefault true;

Most other DEs that enable it do something like the following, so we probably should too?

```nix
services.orca.enable = mkDefault (notExcluded pkgs.orca);
```
