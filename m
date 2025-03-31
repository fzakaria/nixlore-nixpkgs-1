From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: Iso images (because of squashfs)
Date: Mon, 31 Mar 2025 08:45:32 +0000
Message-ID: <390696.c2765554424@nixpkgs.nixlore.dev>
In-Reply-To: <390696@nixpkgs.nixlore.dev>
References: <390696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390696#issuecomment-2765554424
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case anyone has the same issue, while waiting a fix, a workaround for `iso` files is to add a `SOURCE_DATE_EPOCH` to `0` for squashfs in the iso building process.
> 
> Here is a minimal example :
> 
> ```
>       iso = (nixpkgs.lib.nixosSystem {
>         system = "x86_64-linux";
>         modules = [
>           "${nixpkgs}/nixos/modules/installer/cd-dvd/iso-image.nix"
>           { system.stateVersion = "24.11"; }
>         ];
>       }).config.system.build.isoImage.overrideAttrs (oldAttrs: {
>         squashfsCommand = "SOURCE_DATE_EPOCH=0 " + (oldAttrs.squashfsCommand or "");
>       });
> ```

We can just do this by default in our image builder, we do not build any python wheels in that environment.
