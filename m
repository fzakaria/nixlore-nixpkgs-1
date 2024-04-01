From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sysdig: 0.35.3 -> 0.36.0
Date: Mon, 01 Apr 2024 08:37:33 +0000
Message-ID: <300630.rc1546116982@nixpkgs.nixlore.dev>
In-Reply-To: <300630.rc1546070210@nixpkgs.nixlore.dev>
References: <300630@nixpkgs.nixlore.dev> <300630.rc1546070210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300630#discussion_r1546116982
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -72,6 +71,13 @@ stdenv.mkDerivation rec {
>  
>      cp -r ${driver} driver-src
>      chmod -R +w driver-src
> +
> +    # Hacky but needed until https://github.com/draios/sysdig/issues/2077 is resolved for kernel >= 6.8 as strlcpy got removed and build fails
> +    ${lib.optionalString
> +    (kernel != null && lib.versionAtLeast kernel.version "6.8") ''

> I'd guess it's safe to do in all kernel versions we support.

I wouldn't do this it's only removed from kernel >= 6.8 in the kernel-sources build against and so only causing an issue there as the function definition is missing even it would never be used because it has a check in the pm_events.c for kernel-version.
