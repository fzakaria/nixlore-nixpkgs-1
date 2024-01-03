From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mandoc: misc fixes and improvements
Date: Wed, 03 Jan 2024 17:23:04 +0000
Message-ID: <276527.rc1440702659@nixpkgs.nixlore.dev>
In-Reply-To: <276527.patch.3d9b850222e4@nixpkgs.nixlore.dev>
References: <276527@nixpkgs.nixlore.dev> <276527.patch.3d9b850222e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276527#discussion_r1440702659
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -111,3 +111,6 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - QtMultimedia has changed its default backend to `QT_MEDIA_BACKEND=ffmpeg` (previously `gstreamer` on Linux or `darwin` on MacOS).
>    The previous native backends remain available but are now minimally maintained. Refer to [upstream documentation](https://doc.qt.io/qt-6/qtmultimedia-index.html#ffmpeg-as-the-default-backend) for further details about each platform.
> +
> +- `documentation.man.mandoc` now by default uses `MANPATH` to set the directories where mandoc will search for manual pages.
> +  This enables mandoc to find manual pages in Nix profiles. To set `manpath` in mandoc configuration, use `documentation.man.mandoc.settings.manpath` instead.

```suggestion
  This enables mandoc to find manual pages in Nix profiles. To set the manual search path via the `mandoc.conf` configuration file like before, use `documentation.man.mandoc.settings.manpath` instead.
```
