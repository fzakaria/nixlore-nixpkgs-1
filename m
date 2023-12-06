From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: add libsoup_3 and glib-networking; fix runtime
Date: Wed, 06 Dec 2023 21:05:19 +0000
Message-ID: <271975.rc1417977156@nixpkgs.nixlore.dev>
In-Reply-To: <271975.patch.e286d7e6e365@nixpkgs.nixlore.dev>
References: <271975@nixpkgs.nixlore.dev> <271975.patch.e286d7e6e365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271975#discussion_r1417977156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/radiotray-ng/default.nix b/pkgs/applications/audio/radiotray-ng/default.nix
> @@ -89,6 +91,8 @@ stdenv.mkDerivation rec {
>    preFixup = ''
>      gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ dbus ]})
>      wrapProgram $out/bin/rt2rtng --prefix PYTHONPATH : $PYTHONPATH
> +    # for GStreamer

We really can't use a less invasive variable?
