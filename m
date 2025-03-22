From: "krad246" <krad246@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.linux-builder: Does not start on macOS 15.2
Date: Sat, 22 Mar 2025 16:02:16 +0000
Message-ID: <375907.c2745333310@nixpkgs.nixlore.dev>
In-Reply-To: <375907@nixpkgs.nixlore.dev>
References: <375907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375907#issuecomment-2745333310
X-GitHub-Login: krad246
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have successfully run qemu on aarch64-darwin with the patch provided by UTM for a month, but this is not the official solution provided by qemu.
> 
> ```
> qemu.overrideAttrs (
>     _finalAttrs: previousAttrs: {
>       patches =
>         previousAttrs.patches
>         ++ lib.optional stdenv.targetPlatform.isDarwin (
>           fetchpatch {
>             name = "fix-sme-darwin.patch";
>             url = "https://github.com/utmapp/UTM/raw/acbf2ba8cd91f382a5e163c49459406af0b462b7/patches/qemu-9.1.0-utm.patch";
>             hash = "sha256-S7DJSFD7EAzNxyQvePAo5ZZyanFrwQqQ6f2/hJkTJGA=";
>           }
>         );
>     }
>   )
> ```

How did you employ this to change the package for the darwin-builder?

Is it something like modifying ‘nix.linux-builder.config.virtualisation.darwin-builder.package’?

Edit: yes that seems to be correct. Add the code snippet above as an assignment to 'nix.linux-builder.config.virtualisation.qemu.package'
