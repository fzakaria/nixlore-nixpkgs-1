From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: disable DirectFB
Date: Tue, 11 Mar 2025 21:47:59 +0000
Message-ID: <387419.rc1990170501@nixpkgs.nixlore.dev>
In-Reply-To: <387419.rc1990144210@nixpkgs.nixlore.dev>
References: <387419@nixpkgs.nixlore.dev> <387419.rc1990144210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387419#discussion_r1990170501
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -319,8 +317,8 @@ stdenv.mkDerivation rec {
>      "-Dnvcodec=disabled" # Linux-only
>    ] ++ lib.optionals (!stdenv.hostPlatform.isLinux || !gst-plugins-base.waylandEnabled) [
>      "-Dva=disabled" # see comment on `libva` in `buildInputs`
> -  ] ++ lib.optionals (!stdenv.hostPlatform.isLinux || !guiSupport) [
> -    "-Ddirectfb=disabled"
> +  ] ++ [
> +    (lib.mesonEnable "directfb" false)

Done
