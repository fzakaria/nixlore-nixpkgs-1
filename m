From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: make some runtime dependencies optional
Date: Sun, 11 May 2025 13:12:41 +0000
Message-ID: <406118.rc2083521167@nixpkgs.nixlore.dev>
In-Reply-To: <406118.patch.e64161d3caa3@nixpkgs.nixlore.dev>
References: <406118@nixpkgs.nixlore.dev> <406118.patch.e64161d3caa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406118#discussion_r2083521167
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -35,6 +35,7 @@ let
>        kernel ? null,
>        kernelModuleMakeFlags ? [ ],
>        enablePython ? true,
> +      withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,

I feel like Nixpkgs could use some consensus on `enableFoo` vs. `withFoo`. In lieu of that, I’m inclined to prefer `enableSystemd` here (which does have usage in Nixpkgs already, albeit less than `withSystemd`) purely because we already have two other `enableX` in the params here and no `withX`.
