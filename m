From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Wed, 21 May 2025 08:39:36 +0000
Message-ID: <408387.rc2099716598@nixpkgs.nixlore.dev>
In-Reply-To: <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev> <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#discussion_r2099716598
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -368,5 +405,56 @@ in
> [...]
> +        }
> +        {
> +          assertion = cfg.panicOnChecksumMismatch;
> +          message = "Disabling panicOnChecksumMismatch allows bypassing secure boot.";
> +        }
> +        {
> +          assertion = cfg.efiSupport;
> +          message = "Enabling boot.loader.limine.enableSecureBoot on a non-efi system doesn't make much sense.";

```suggestion
          message = "Secure boot is only supported on EFI systems.";
```
