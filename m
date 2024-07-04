From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpu-screen-recorder{,-gtk}: Update to unstable-2024-07-05 (+ systemd unit and capabilities)
Date: Thu, 04 Jul 2024 15:24:48 +0000
Message-ID: <324585.rc1665849474@nixpkgs.nixlore.dev>
In-Reply-To: <324585.patch.cddf0244b34d@nixpkgs.nixlore.dev>
References: <324585@nixpkgs.nixlore.dev> <324585.patch.cddf0244b34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324585#discussion_r1665849474
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
> @@ -37,16 +43,21 @@ stdenv.mkDerivation {
> [...]
> -    ./build.sh
> -  '';
> +  mesonFlags = [
> +    # FIXME: systemd unit file gets installed to absolute path.
> +    "-Dsystemd=false"
> +
> +    # FIXME: Capabilities can not be set if not running the build with root permissions.
> +    "-Dcapabilities=false"

Would appreciate to have some feedback/help on this, I'm unfortunately too little of a NixOS aficionado to figure this out myself (or if it is even possible).

```
Running custom install script '/build/extra/meson_post_install.sh'
unable to set CAP_SETFCAP effective capability: Operation not permitted
\n!!! Please re-run install as root\n
unable to set CAP_SETFCAP effective capability: Operation not permitted
FAILED: install script '/build/extra/meson_post_install.sh' failed with exit code 1.
```
