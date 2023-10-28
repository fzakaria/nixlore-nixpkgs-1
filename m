From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib.systems.inspect:_isEfi_=E2=86=92_hasEfi_ren?= =?utf-8?q?ame?=
Date: Sat, 28 Oct 2023 07:54:42 +0000
Message-ID: <263711.rc1375196089@nixpkgs.nixlore.dev>
In-Reply-To: <263711.rc1374513164@nixpkgs.nixlore.dev>
References: <263711@nixpkgs.nixlore.dev> <263711.rc1374513164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263711#discussion_r1375196089
X-GitHub-Login: alyssais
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

AIUI, the gold standard is to introduce the new way, wait a release cycle, add a warning, wait a release cycle, and then remove the old way, so that external projects can always support both stable and unstable Nixpkgs without having to add conditionals.

But you're very probably right that nobody actually is going to be using this.
