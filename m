From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Mon, 24 Mar 2025 01:57:25 +0000
Message-ID: <388902.rc2009353427@nixpkgs.nixlore.dev>
In-Reply-To: <388902.patch.4bfed7f589a5@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.patch.4bfed7f589a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r2009353427
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -105,6 +105,14 @@ in
>          '';
>        };
>  
> +      xorg = lib.mkOption {

I think we probably want an assertion for `xorg || wayland`:

```nix
assertions = [
  {
    assertion = cfg.gdm.xorg || cfg.gdm.wayland;
    message = "TODO";
  }
]
```

Or is it supported to disable both?
