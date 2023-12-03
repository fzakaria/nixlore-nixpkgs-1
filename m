From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6.qtmultimedia: Enable ffmpeg/VAAPI backend
Date: Sun, 03 Dec 2023 20:27:41 +0000
Message-ID: <271922.rc1413201379@nixpkgs.nixlore.dev>
In-Reply-To: <271922.patch.91b8e472a5b7@nixpkgs.nixlore.dev>
References: <271922@nixpkgs.nixlore.dev> <271922.patch.91b8e472a5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271922#discussion_r1413201379
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -50,3 +50,6 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>    - New instances of Gitea using MySQL now ignore the `[database].CHARSET` config option and always use the `utf8mb4` charset, existing instances should migrate via the `gitea doctor convert` CLI command.
>  
>  - The `hardware.pulseaudio` module now sets permission of pulse user home directory to 755 when running in "systemWide" mode. It fixes [issue 114399](https://github.com/NixOS/nixpkgs/issues/114399).
> +
> +- QtMultimedia has changed its default backend to `QT_MEDIA_BACKEND=ffmpeg` (previously `gstreamer` on Linux or `darwin` on MacOS).
> +  The previous native backends remain available but are now minimally maintained. Refer to [upstream documentation](https://doc.qt.io/qt-6/qtmultimedia-index.html#ffmpeg-as-the-default-backend) for further details about each platform.

I'm also not sure whether to ask that this be backported to 23.11 - I'd personally like it to be, and it kind of seems like it should given that this is upstream's default and they are pretty negative on continued support for gstreamer:
> https://doc.qt.io/qt-6.5/qtmultimedia-index.html#backend-support
> Furthermore, even some major issues with the gstreamer backend (on Linux) won't be fixed since gstreamer is difficult to debug and is further complicated as it is dependent on Linux distributions.

But it does affect the set of supported codecs (though mostly for the better...).

Opinions welcome on that too - for now I only added to 24.05 release notes "Notable changes"
