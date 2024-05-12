From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gnome-keyring: add SSH support by exporting SSH_AUTH_SOCK
Date: Sun, 12 May 2024 07:40:45 +0000
Message-ID: <310978.rc1597573102@nixpkgs.nixlore.dev>
In-Reply-To: <310978.patch.f27533c6c216@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev> <310978.patch.f27533c6c216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978#discussion_r1597573102
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
> @@ -24,14 +26,23 @@
>          '';
>        };
>  
> +      enableSSHSupport = lib.mkOption {

This can be a `mkEnableOption`. 
```nix
enableSSHSupport = lib.mkEnableOption "SSH agent support for GNOME Keyring by setting the SSH_AUTH_SOCK environment variable";
```
