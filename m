From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix remote development server
Date: Tue, 12 Mar 2024 16:53:57 +0000
Message-ID: <284857.rc1521819287@nixpkgs.nixlore.dev>
In-Reply-To: <284857.rc1498402041@nixpkgs.nixlore.dev>
References: <284857@nixpkgs.nixlore.dev> <284857.rc1498402041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284857#discussion_r1521819287
X-GitHub-Login: panda2134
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

> Yeah, the fact that they all have different launcher scripts makes this harder than it has to be....
> 
> I wonder if you could replace the current patch with one that just disables the problematic fontconfig section, and then use a wrapper to set `REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS=0` by default.

This variable (`REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS`) is assigned within the script, so I guess a wrapper would not help here.
