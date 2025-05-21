From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Wed, 21 May 2025 07:49:04 +0000
Message-ID: <408387.rc2099606097@nixpkgs.nixlore.dev>
In-Reply-To: <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev> <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#discussion_r2099606097
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -47,6 +50,40 @@ in
> [...]
> +    testSecureBoot = lib.mkEnableOption null // {
> +      internal = true;
> +      description = ''
> +        DO NOT ENABLE ON A REAL SYSTEM
> +        Creates secure boot signing keys and enrolls them during bootloader installation.
> +        This is used for automated nixos tests.
> +      '';
> +    };

```suggestion
    testSecureBoot = lib.mkEnableOption null // {
      internal = true;
      description = ''
        Creates secure boot signing keys and enrolls them during bootloader installation.
        
        ::: {.note}
        This is used for automated nixos tests.
        NOT INTENDED to be used on a real system.
        :::
      '';
    };
```
