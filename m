From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: use apple-sdk_13; fix build
Date: Mon, 23 Dec 2024 22:09:20 +0000
Message-ID: <367606.rc1896159066@nixpkgs.nixlore.dev>
In-Reply-To: <367606.patch.b1c19ac8f98d@nixpkgs.nixlore.dev>
References: <367606@nixpkgs.nixlore.dev> <367606.patch.b1c19ac8f98d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367606#discussion_r1896159066
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15183,17 +15183,8 @@ with pkgs;
> [...]
>  
>    qemu = callPackage ../applications/virtualization/qemu {
> -    inherit (darwin.apple_sdk_12_3.frameworks) CoreServices Cocoa Hypervisor Kernel vmnet;
>      inherit (darwin.stubs) rez setfile;
>      inherit (darwin) sigtool;
> -    stdenv =
> -      if stdenv.hostPlatform.isDarwin then
> -        overrideSDK stdenv {

There is another `overrideSDK` in `qemu` that can probably be removed?
https://github.com/NixOS/nixpkgs/blob/7dd2a130125087149391057d00c8927fa73da18e/pkgs/applications/virtualization/qemu/default.nix#L60-L68
