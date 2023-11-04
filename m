From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: disable enableRealtime by default and remove nonworking patch
Date: Sat, 04 Nov 2023 06:17:15 +0000
Message-ID: <265358.rc1382341908@nixpkgs.nixlore.dev>
In-Reply-To: <265358.patch.2744db60040b@nixpkgs.nixlore.dev>
References: <265358@nixpkgs.nixlore.dev> <265358.patch.2744db60040b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265358#discussion_r1382341908
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
> @@ -45,7 +45,9 @@ in {
>      enableRealtime = mkEnableOption (lib.mdDoc ''
>        add CAP_SYS_NICE capability on `sway` binary for realtime scheduling
>        privileges. This may improve latency and reduce stuttering, specially in
> -      high load scenarios'') // { default = true; };
> +      high load scenarios.
> +      Will break programs which depend on glibc `UNSECURE_ENVVARS'
> +      <https://codebrowser.dev/glibc/glibc/sysdeps/generic/unsecvars.h.html>'');

Made the comment better

https://github.com/NixOS/nixpkgs/blob/880c206efc49f624b12270564a2c9f041c0af3c7/nixos/modules/security/wrappers/wrapper.c#L177-L196
