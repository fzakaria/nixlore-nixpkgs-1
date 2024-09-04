From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unl0kr: 2.0.0 -> 3.2.0
Date: Wed, 04 Sep 2024 21:41:28 +0000
Message-ID: <319126.c2330195066@nixpkgs.nixlore.dev>
In-Reply-To: <319126@nixpkgs.nixlore.dev>
References: <319126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319126#issuecomment-2330195066
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'm doing it wrong, but I added this as a module in my flake:
> 
> ```
>                                 ({inputs, pkgs, ...}: {
>                                         nixpkgs.overlays = [
>                                                 (final: prev: {
>                                                   # Contains various fixes since 2.0.0.
> 
>                                                   unl0kr = prev.unl0kr.overrideAttrs (finalAttrs: oldAttrs: {
>                                                     version = "3.2.0";
> 
>                                                     src = oldAttrs.src.override {
>                                                       owner = "postmarketOS";
>                                                       repo = "buffybox";
>                                                       rev = finalAttrs.version;
>                                                       hash = "sha256-nZX7mSY9IBIhVNmOD6mXI1IF2TgyKLc00a8ADAvVLB0=";
>                                                     };
> 
>                                                     sourceRoot = "${finalAttrs.src.name}/unl0kr";
>                                                   });
>                                                 })
>                                         ];
>                                 }) # Overlays
> ```

Suspicions confirmed, unl0kr v3.2.0 will NOT work if amdgpu is loaded.

Jovian-NixOS has the same problem on the Steam Deck (albeit it's probably v2.0.0) which is solved by NOT loading amdgpu on stage 1.
