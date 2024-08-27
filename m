From: "dxwil" <dxwil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box64: add option for apple silicon
Date: Tue, 27 Aug 2024 10:46:48 +0000
Message-ID: <337672.c2312183094@nixpkgs.nixlore.dev>
In-Reply-To: <337672@nixpkgs.nixlore.dev>
References: <337672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337672#issuecomment-2312183094
X-GitHub-Login: dxwil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to the [wide variety of specific platforms that can be targeted with options](https://github.com/ptitSeb/box64/blob/99f2207fd4c64d00e30d29aeade5929e8f907928/CMakeLists.txt#L8-L23), my idea was to let users override box{86,64} on their end as needed, instead of making an option for every possible target.
>
> > Perhaps there is a way to auto detect the M1 cpu and set the flag automatically
>
> Shouldn't be possible, because that would be impure and give different build results with the same build config, based on the specific ARM platform that is doing the build.
>
> You should look into `<drv>.overrideAttrs` to apply custom build options, and depending on your needs [`nixpkgs.overlays`](https://nixos.org/manual/nixpkgs/stable/#sec-overlays-argument) to apply this Nixpkgs-wide if other derivations need to re-use it. If you just want to install an optimised `box64`:
>
> ```nix
> environment.systemPackages = with pkgs; [
>   # Optimised for my hardware
>   (box64.overrideAttrs (oldAttrs: {
>     cmakeFlags = oldAttrs.cmakeFlags ++ [
>       (lib.cmakeBool "M1" true)
>     ];
>   }))
> ];
> ```
Yeah makes sense
