From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: add libsoup_3 and glib-networking; fix runtime
Date: Wed, 06 Dec 2023 22:36:08 +0000
Message-ID: <271975.rc1418055980@nixpkgs.nixlore.dev>
In-Reply-To: <271975.rc1417977156@nixpkgs.nixlore.dev>
References: <271975@nixpkgs.nixlore.dev> <271975.rc1417977156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271975#discussion_r1418055980
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/radiotray-ng/default.nix b/pkgs/applications/audio/radiotray-ng/default.nix
> @@ -89,6 +91,8 @@ stdenv.mkDerivation rec {
>    preFixup = ''
>      gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ dbus ]})
>      wrapProgram $out/bin/rt2rtng --prefix PYTHONPATH : $PYTHONPATH
> +    # for GStreamer

not if it needs to work. the glib module load system will only look in the glib/lib directory for the libsoup-xx.so. there was a PR to work around this issue, https://github.com/NixOS/nixpkgs/pull/264293, but it was abandoned before it was completed. without a change to glib or gstreamer using LD_LIBRARY_PATH seems to be the only option left.
