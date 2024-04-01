From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sysdig: 0.35.3 -> 0.36.0
Date: Mon, 01 Apr 2024 07:29:11 +0000
Message-ID: <300630.rc1546049567@nixpkgs.nixlore.dev>
In-Reply-To: <300630.patch.1a92639f290e@nixpkgs.nixlore.dev>
References: <300630@nixpkgs.nixlore.dev> <300630.patch.1a92639f290e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300630#discussion_r1546049567
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -72,6 +72,13 @@ stdenv.mkDerivation rec {
>  
>      cp -r ${driver} driver-src
>      chmod -R +w driver-src
> +
> +    # Hacky but needed until https://github.com/draios/sysdig/issues/2077 is resolved for kernel >= 6.8 as strlcpy got removed and build fails

This is hacky but the simplest solution (I found) to fix the build and due to the condition in the code I'm sure it's not executed for 6.8-kernel - is there a better way?

Tried combinations with "-Wno-error" etc. but seems to not be help.
