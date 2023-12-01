From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] In-kernel Rust on Linux (Optional)
Date: Fri, 01 Dec 2023 01:40:58 +0000
Message-ID: <271222.rc1411504112@nixpkgs.nixlore.dev>
In-Reply-To: <271222.patch.46bb06731e27@nixpkgs.nixlore.dev>
References: <271222@nixpkgs.nixlore.dev> <271222.patch.46bb06731e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271222#discussion_r1411504112
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -89,9 +92,7 @@ let
>  
>    # Combine the `features' attribute sets of all the kernel patches.
>    kernelFeatures = lib.foldr (x: y: (x.features or {}) // y) ({
> -    iwlwifi = true;
>      efiBootStub = true;
> -    needsCifsUtils = true;

I think you've got unrelated changes leaking into this PR here.
