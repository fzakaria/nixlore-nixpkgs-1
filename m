From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: disable enableRealtime by default and remove nonworking patch
Date: Sat, 04 Nov 2023 16:40:40 +0000
Message-ID: <265358.rc1382427470@nixpkgs.nixlore.dev>
In-Reply-To: <265358.patch.2744db60040b@nixpkgs.nixlore.dev>
References: <265358@nixpkgs.nixlore.dev> <265358.patch.2744db60040b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265358#discussion_r1382427470
X-GitHub-Login: thiagokokada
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
> +      Will break programs which depend on glibc's `UNSECURE_ENVVARS` set before launching sway
> +      <https://codebrowser.dev/glibc/glibc/sysdeps/generic/unsecvars.h.html>'');

```suggestion
      high load scenarios.
      
      Will break programs which depend on glibc's `UNSECURE_ENVVARS` set before launching sway
      <https://codebrowser.dev/glibc/glibc/sysdeps/generic/unsecvars.h.html>, and
      it is known to leak capabilities to other programs run inside Sway.
      
      As an alternative, you can set 
      `security.pam.loginLimits = [{ domain = "@users"; item = "rtprio"; type = "-"; value = 1; }]`
      in your config. This has none of the downsides described above, however any
      program running under "users" group will have permission to request real-time
      capabilities'');
```
