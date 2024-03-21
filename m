From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mattermost-desktop gitlab sso login fix.
Date: Thu, 21 Mar 2024 16:34:29 +0000
Message-ID: <279645.rc1534257706@nixpkgs.nixlore.dev>
In-Reply-To: <279645.patch.77cbb7003452@nixpkgs.nixlore.dev>
References: <279645@nixpkgs.nixlore.dev> <279645.patch.77cbb7003452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279645#discussion_r1534257706
X-GitHub-Login: sochotnicky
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

I think perhaps instead of this we should add normal mattermost handler and make sure we build with NODE_ENV=production as per comments in https://github.com/mattermost/desktop/issues/2942?
