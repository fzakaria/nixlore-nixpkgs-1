From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mattermost-desktop gitlab sso login fix.
Date: Tue, 26 Mar 2024 21:09:33 +0000
Message-ID: <279645.rc1540116541@nixpkgs.nixlore.dev>
In-Reply-To: <279645.rc1534257706@nixpkgs.nixlore.dev>
References: <279645@nixpkgs.nixlore.dev> <279645.rc1534257706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279645#discussion_r1540116541
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/mime-type.patch b/pkgs/applications/networking/instant-messengers/mattermost-desktop/mime-type.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 63aabe8b..dd9cf292 100755
> +--- a/create_desktop_file.sh
> ++++ b/create_desktop_file.sh
> +@@ -12,6 +12,7 @@ Comment=Mattermost Desktop application for Linux
> + Exec="${FULL_PATH}/mattermost-desktop" %U
> + Terminal=false
> + Type=Application
> ++MimeType=x-scheme-handler/mattermost-dev

Setting the `NODE_ENV` won't actually change that, because the `electron-is-dev` package uses `electron.app.isPackaged`. It provides an escape hatch for using an environment vairable to disable it, however, so the derivation could just add `--set-default ELECTRON_IS_DEV 0` to the `makeWrapper` flags instead of doing all of this patching
