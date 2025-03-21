From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Fri, 21 Mar 2025 15:25:37 +0000
Message-ID: <385706.rc2007821281@nixpkgs.nixlore.dev>
In-Reply-To: <385706.rc2007283859@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev> <385706.rc2007283859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#discussion_r2007821281
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -200,7 +200,8 @@ let
>        # don't support dynamic linking, but don't get the `staticMarker`.
>        # `pkgsStatic` sets `isStatic=true`, so `pkgsStatic.hostPlatform` always
>        # has the `staticMarker`.
> -      isStatic = final.isWasi || final.isRedox;
> +      isStatic = final.isWasi || final.isRedox ||
> +        final.parsed.abi.name == "llvm" || final.libc == "llvm";

We do have one, I forgot I added it in.
