From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] espanso: 2.1.8 -> 2.2-unstable-2024-05-14
Date: Mon, 20 May 2024 09:24:26 +0000
Message-ID: <311724.rc1606499646@nixpkgs.nixlore.dev>
In-Reply-To: <311724.rc1605962138@nixpkgs.nixlore.dev>
References: <311724@nixpkgs.nixlore.dev> <311724.rc1605962138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311724#discussion_r1606499646
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5135,7 +5135,8 @@ with pkgs;
>    eschalot = callPackage ../tools/security/eschalot { };
>  
>    espanso = callPackage ../applications/office/espanso {
> -    inherit (darwin.apple_sdk.frameworks) AppKit Cocoa Foundation IOKit Kernel AVFoundation Carbon QTKit AVKit WebKit;
> +    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;

Removed the explicit sdk selection for now since it doesn't fully fix the build. I think this should be done as a follow-up and once a real solution is known.
