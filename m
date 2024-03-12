From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix remote development server
Date: Tue, 12 Mar 2024 17:25:08 +0000
Message-ID: <284857.rc1521861037@nixpkgs.nixlore.dev>
In-Reply-To: <284857.rc1498402041@nixpkgs.nixlore.dev>
References: <284857@nixpkgs.nixlore.dev> <284857.rc1498402041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284857#discussion_r1521861037
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch b/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch
> @@ -1,17 +1,36 @@
> [...]
>   fi
>  
> +-if [ $REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS -eq 1 ]; then
>  +REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS=0
>  +
> - if [ $REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS -eq 1 ]; then
> ++if false; then
>     SELFCONTAINED_LIBS="$REMOTE_DEV_SERVER_DIR/selfcontained/lib"

I'm pretty sure that it only does so if it isn't already set, the variable is documented as part of the public interface:

>   echo "  REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS  set to '0' to skip using bundled X11 and other linux libraries from plugins/remote-dev-server/selfcontained. Use everything from the system."
>   echo "                                             by default bundled libraries are used"
