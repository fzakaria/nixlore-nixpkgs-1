From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib.systems.inspect:_isEfi_=E2=86=92_hasEfi_ren?= =?utf-8?q?ame?=
Date: Fri, 27 Oct 2023 13:39:53 +0000
Message-ID: <263711.rc1374603121@nixpkgs.nixlore.dev>
In-Reply-To: <263711.rc1374513164@nixpkgs.nixlore.dev>
References: <263711@nixpkgs.nixlore.dev> <263711.rc1374513164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263711#discussion_r1374603121
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -91,7 +91,9 @@ rec {
>      isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf muslabin32 muslabi64 ];
>      isUClibc       = with abis; map (a: { abi = a; }) [ uclibc uclibceabi uclibceabihf ];
>  
> -    isEfi = [
> +    # This is the list of platforms which can potentially have a UEFI firmware
> +    # This is helpful to know when to emit UEFI binaries along your software, e.g. for boot or more.
> +    hasEfi = [

I would be surprised because I think most people would hardcode the result of the boolean (either build for UEFI or not) and rarely manage multiple platform firmwares outside of Nix.
Nevertheless, if we do a deprecation cycle, would you think a release cycle would be enough?
