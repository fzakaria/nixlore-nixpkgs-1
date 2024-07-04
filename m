From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpu-screen-recorder{,-gtk}: Update to unstable-2024-07-05 (+ systemd unit and capabilities)
Date: Thu, 04 Jul 2024 19:58:47 +0000
Message-ID: <324585.rc1666035141@nixpkgs.nixlore.dev>
In-Reply-To: <324585.rc1665849474@nixpkgs.nixlore.dev>
References: <324585@nixpkgs.nixlore.dev> <324585.rc1665849474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324585#discussion_r1666035141
X-GitHub-Login: dec05eba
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

In the case of nix it has to be done differently: https://github.com/NixOS/nixpkgs/issues/275481
